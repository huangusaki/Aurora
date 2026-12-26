import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

import 'package:aurora/features/assistant/data/assistant_memory_job_entity.dart';
import 'package:aurora/features/assistant/data/assistant_memory_service.dart';
import 'package:aurora/features/assistant/domain/assistant.dart';
import 'package:aurora/features/chat/data/chat_storage.dart';
import 'package:aurora/features/chat/domain/message.dart';
import 'package:aurora/features/chat/presentation/chat_provider.dart';
import 'package:aurora/features/chat/presentation/widgets/translation_shared.dart';
import 'package:aurora/features/knowledge/data/knowledge_storage.dart';
import 'package:aurora/features/settings/data/provider_config_entity.dart';
import 'package:aurora/features/settings/data/settings_storage.dart';
import 'package:aurora/features/settings/domain/provider_route_config.dart';
import 'package:aurora/features/settings/presentation/settings_provider.dart';
import 'package:aurora/features/sync/application/backup_service.dart';
import 'package:aurora/features/sync/domain/backup_entity.dart';
import 'package:aurora/shared/services/llm_service.dart';
import 'package:aurora/shared/services/model_routed_llm_service.dart';
import 'package:aurora/shared/services/provider_capability_gateway.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TempPaths extends PathProviderPlatform {
  _TempPaths(this.path);
  final String path;
  @override
  Future<String> getApplicationSupportPath() async => path;
  @override
  Future<String> getApplicationDocumentsPath() async => path;
  @override
  Future<String> getTemporaryPath() async => path;
}

class _Vectors extends Fake implements ProviderCapabilityGateway {
  @override
  Future<List<List<double>>> embedTexts({
    required ProviderConfig provider,
    required String model,
    required List<String> inputs,
  }) async =>
      [
        for (final _ in inputs) [1, 0]
      ];
}

class _MemoryModel extends Fake implements LLMService {
  final started = Completer<void>();
  final response = Completer<LLMResponseChunk>();
  int calls = 0;
  @override
  Future<LLMResponseChunk> getResponse(
    List<Message> messages, {
    List<Map<String, dynamic>>? tools,
    String? toolChoice,
    String? model,
    String? providerId,
    CancelToken? cancelToken,
  }) {
    calls++;
    if (!started.isCompleted) started.complete();
    return response.future;
  }
}

void main() {
  late Directory temp;
  late SettingsStorage storage;
  setUpAll(() async {
    final config = File('.dart_tool/package_config.json');
    final packages =
        jsonDecode(await config.readAsString())['packages'] as List;
    final package =
        packages.singleWhere((p) => p['name'] == 'isar_community_flutter_libs');
    final file = Platform.isWindows
        ? 'windows/libisar.dll'
        : Platform.isMacOS
            ? 'macos/libisar.dylib'
            : 'linux/libisar.so';
    await Isar.initializeIsarCore(
      libraries: {
        Abi.current(): config.absolute.uri
            .resolve('${package['rootUri']}/$file')
            .toFilePath()
      },
      download: false,
    );
  });
  setUp(() async {
    temp = await Directory.systemTemp.createTemp('aurora-data-test-');
    PathProviderPlatform.instance = _TempPaths(temp.path);
    SharedPreferences.setMockInitialValues(
        {'settings_storage.legacy_migration_completed.v1': true});
    storage = SettingsStorage();
    await storage.init();
  });
  tearDown(() async {
    await storage.isar.close();
    await temp.delete(recursive: true);
  });

  test('Gemini uses saved model routes and leaves legacy settings on disk',
      () async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    final base = 'http://127.0.0.1:${server.port}';
    final requests = <(Uri, String?, String)>[];
    server.listen((request) async {
      requests.add((
        request.uri,
        request.headers.value('x-goog-api-key'),
        await utf8.decoder.bind(request).join()
      ));
      const payload = '{"candidates":[{"content":{"parts":[{"text":"ok"}]}}]}';
      final sse = request.uri.queryParameters['alt'] == 'sse';
      request.response.headers.contentType = sse
          ? ContentType('text', 'event-stream', charset: 'utf-8')
          : ContentType.json;
      request.response.write(sse ? 'data: $payload\n\n' : payload);
      await request.response.close();
    });

    final legacy = {
      '_aurora_transport_mode': 'gemini_native',
      '_aurora_transport_base_url': '$base/old',
      '_aurora_transport_api_key': 'old-key'
    };
    final entity = ProviderConfigEntity()
      ..providerId = 'gateway'
      ..name = 'Gateway'
      ..baseUrl = '$base/provider'
      ..globalSettingsJson = jsonEncode(legacy)
      ..modelSettingsJson = jsonEncode({'sync': legacy});
    await storage.saveProvider(entity);
    Future<ProviderConfigEntity> read() async => (await storage.loadProviders())
        .singleWhere((item) => item.providerId == entity.providerId);
    final old = ProviderConfig.fromEntity(await read());
    expect(old.providerProtocol, ProviderProtocol.openaiCompatible);
    final notifier = SettingsNotifier(
        storage: storage, initialProviders: [old], initialActiveId: old.id);
    addTearDown(notifier.dispose);
    await notifier.updateProvider(
      id: old.id,
      providerProtocol: ProviderProtocol.gemini,
      capabilityConfig: const ProviderCapabilityConfig(routes: {
        ProviderCapability.chat: CapabilityRouteConfig(
            preset: ProtocolPreset.geminiNativeGenerateContent),
      }),
    );
    final messages = [Message.user('hello')];
    final keyless = await ModelRoutedLlmService(notifier.state)
        .getResponse(messages, model: 'sync');
    expect(keyless.content?.toLowerCase(), contains('api key'));
    expect(requests, isEmpty);

    ModelCapabilityOverride route(RouteAuthMode mode) =>
        ModelCapabilityOverride(routes: {
          ProviderCapability.chat: CapabilityRouteConfig(
              baseUrlOverride: '$base/model',
              apiKeyOverride: 'model-key',
              authMode: mode,
              authQueryKey: 'token'),
        });
    await notifier.updateProvider(id: old.id, modelCapabilityOverrides: {
      'sync': route(RouteAuthMode.customHeader),
      'stream': route(RouteAuthMode.query),
    });
    await notifier.updateProvider(id: old.id, name: 'Renamed');
    final stored = await read();
    expect(jsonDecode(stored.globalSettingsJson!), legacy);
    expect(jsonDecode(stored.modelSettingsJson!), {'sync': legacy});
    final service = ModelRoutedLlmService(SettingsState(
        providers: [ProviderConfig.fromEntity(stored)],
        activeProviderId: old.id,
        viewingProviderId: old.id));
    final response = await service.getResponse(messages, model: 'sync');
    expect(response.content, 'ok');
    final chunks =
        await service.streamResponse(messages, model: 'stream').toList();
    expect(chunks.map((chunk) => chunk.content), ['ok']);
    expect(
        requests.map((r) => (r.$1.path, r.$2, r.$1.queryParameters['token'])), [
      ('/model/v1beta/models/sync:generateContent', 'model-key', null),
      ('/model/v1beta/models/stream:streamGenerateContent', null, 'model-key'),
    ]);
    for (final request in requests) {
      expect(request.$3, isNot(contains('_aurora_transport')));
      expect(request.$3, isNot(contains('old-key')));
    }
  });

  test('adding providers to a fresh database preserves defaults and new rows',
      () async {
    final initial = ProviderConfig.fromEntities(
        await storage.loadProviders(defaults: ProviderConfig.defaultEntities));
    final notifier = SettingsNotifier(
        storage: storage,
        initialProviders: initial,
        initialActiveId: initial.first.id);
    addTearDown(notifier.dispose);
    await Future.wait([notifier.addProvider(), notifier.addProvider()]);
    final rows = await storage.loadProviders();
    expect(rows.map((row) => row.providerId).toSet(),
        notifier.state.providers.map((p) => p.id).toSet());
    expect(rows.map((row) => row.name),
        unorderedEquals(['OpenAI', 'Custom', 'New Provider', 'New Provider']));
  });

  test('concurrent settings updates preserve fields and the existing record ID',
      () async {
    await storage.saveAppSettings(userName: 'Ada');
    final before = (await storage.loadAppSettings())!;
    await Future.wait([
      storage.saveAppSettings(fontSize: 18),
      storage.saveLastTopicId('topic'),
      storage.saveLastSessionId('session'),
    ]);
    final after = (await storage.loadAppSettings())!;
    expect([
      after.id,
      after.userName,
      after.fontSize,
      after.lastTopicId,
      after.lastSessionId
    ], [
      before.id,
      'Ada',
      18,
      'topic',
      'session'
    ]);
  });

  test(
      'branch edits stay isolated and backups preserve parents and translations',
      () async {
    final chat = ChatStorage(storage);
    final root = await chat.createSession(uuid: 'parent');
    final branch =
        await chat.createSession(uuid: 'branch', parentSessionId: root);
    final rootMessage = await chat.saveMessage(Message.user('original'), root);
    await chat.saveHistory(await chat.loadHistory(root), branch);
    final copy = (await chat.loadHistory(branch)).single;
    expect(copy.id, isNot(rootMessage));
    await chat.updateMessage(copy.copyWith(content: 'edited'));
    await chat.deleteMessage(copy.id, sessionId: branch);
    final fresh = ChatStorage(storage);
    expect((await fresh.loadHistory(root)).single.content, 'original');
    expect(await fresh.loadHistory(branch), isEmpty);

    const original =
        '  You are a professional translator\r\nSource text:\r\n原文  ';
    await chat.saveMessage(Message.user(original), 'translation');
    final backup = BackupService(storage);
    final file = '${temp.path}/branch.zip';
    await backup.exportToLocalFile(file);
    await backup.clearAllData();
    await backup.importFromLocalFile(file);
    expect((await fresh.getSession(branch))!.parentSessionId, root);
    final restored = await ChatStorage(storage).loadHistory('translation');
    expect(lastTranslationSource(ChatState(messages: restored)), original);
    final legacy = SessionBackup.fromEntity((await fresh.getSession(branch))!)
        .toJson()
      ..remove('parentSessionId');
    expect(SessionBackup.fromJson(legacy).parentSessionId, isNull);
  });

  test(
      'failed reimport preserves text and missing vectors do not match unrelated queries',
      () async {
    final kb = KnowledgeStorage(storage, gateway: _Vectors());
    final base = await kb.createBase(name: 'test');
    final file = File('${temp.path}/words.txt');
    await file.writeAsString('original words');
    await kb.ingestFiles(baseId: base, filePaths: [file.path]);
    await file.writeAsString('');
    expect(
        (await kb.ingestFiles(baseId: base, filePaths: [file.path]))
            .failureCount,
        1);
    expect(
        (await kb.retrieveContext(query: 'original', baseIds: [base]))
            .chunks
            .single
            .text,
        'original words');
    final vectorFile = File('${temp.path}/vector.txt');
    await vectorFile.writeAsString('embedded words');
    final provider = ProviderConfig(id: 'p', name: 'P');
    await kb.ingestFiles(
        baseId: base,
        filePaths: [vectorFile.path],
        useEmbedding: true,
        embeddingProvider: provider,
        embeddingModel: 'm');
    final result = await kb.retrieveContext(
        query: 'unrelated',
        baseIds: [base],
        useEmbedding: true,
        embeddingProvider: provider,
        embeddingModel: 'm');
    expect(result.usedEmbedding, isTrue);
    expect(result.chunks.map((chunk) => chunk.text), ['embedded words']);
  });

  test('concurrent memory triggers claim a buffered request once', () async {
    const assistant = Assistant(id: 'a', name: 'A', enableMemory: true);
    final settings = SettingsState(
        providers: [],
        activeProviderId: 'p',
        viewingProviderId: 'p',
        memoryIdleSeconds: 0,
        memoryMinNewUserMessages: 1);
    final chat = ChatStorage(storage);
    for (final user in [true, false]) {
      await chat.saveMessage(
          Message(
              id: '',
              isUser: user,
              content: 'text',
              timestamp: DateTime.now(),
              assistantId: 'a',
              requestId: 'r'),
          'session');
    }
    final model = _MemoryModel();
    final memory =
        AssistantMemoryService(isar: storage.isar, llmService: model);
    addTearDown(memory.dispose);
    Future<void> trigger() => memory.onRequestCompleted(
        assistant: assistant, settings: settings, requestId: 'r');
    final pending = [trigger(), trigger(), trigger()];
    await model.started.future;
    model.response.complete(const LLMResponseChunk(content: '{"ops":[]}'));
    await Future.wait(pending);
    expect(model.calls, 1);
    final job =
        (await storage.isar.assistantMemoryJobEntitys.where().findAll()).single;
    expect([job.status, job.attemptCount], ['succeeded', 1]);
  });
}
