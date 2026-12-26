import 'dart:async';

import 'package:aurora/features/cleaner/domain/cleaner_path_policy_pack.dart';
import 'package:aurora/features/chat/domain/message.dart';
import 'package:aurora/features/cleaner/application/llm_cleaner_ai_advisor.dart';
import 'package:aurora/features/cleaner/domain/cleaner_models.dart';
import 'package:aurora/features/cleaner/domain/cleaner_services.dart';
import 'package:aurora/features/cleaner/presentation/cleaner_provider.dart';
import 'package:aurora/features/settings/data/settings_storage.dart';
import 'package:aurora/features/settings/presentation/settings_provider.dart';
import 'package:aurora/shared/riverpod_legacy.dart';
import 'package:aurora/shared/services/llm_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

class _Scanner implements CleanerScanner {
  @override
  Future<List<CleanerCandidate>> scan(CleanerScanOptions options,
      {bool Function()? shouldStop}) async {
    return [
      for (final id in ['a', 'b', 'c'])
        CleanerCandidate(
          id: id,
          path: '/tmp/$id.log',
          sizeBytes: 12,
          modifiedAt: DateTime.utc(2020),
          kind: CleanerCandidateKind.cache,
          isProtected: id == 'b',
          recoverable: true,
          source: 'test',
        ),
    ];
  }
}

class _Model extends Fake implements LLMService {
  final started = Completer<void>();
  final release = Completer<void>();
  int requests = 0;

  @override
  Future<LLMResponseChunk> getResponse(List<Message> messages,
      {List<Map<String, dynamic>>? tools,
      String? toolChoice,
      String? model,
      String? providerId,
      CancelToken? cancelToken}) async {
    if (++requests == 1) {
      started.complete();
      await release.future;
    }
    return const LLMResponseChunk(content: '');
  }
}

class _Settings extends SettingsNotifier {
  _Settings()
      : super(
            storage: SettingsStorage(),
            initialProviders: [],
            initialActiveId: '');

  @override
  Future<void> loadPresets() async {}
}

void main() {
  test(
      'directory selection compares parents in both directions at path boundaries',
      () {
    final overlaps = CleanerPathPolicyPack.overlapsAnyDirectory;
    expect(overlaps(r'C:\Cache', ['c:/cache//tmp/']), isTrue);
    expect(overlaps(r'C:\Cache', ['c:/']), isTrue);
    expect(overlaps(r'\\server\share\tmp', ['//server/share']), isTrue);
    expect(overlaps('/cache', ['/cache-old']), isFalse);
    expect(overlaps('/cache/temp', ['/cache/temp2']), isFalse);
    expect(overlaps('/tmp', ['/']), isTrue);
  });

  test(
      'resuming a scan reviews only pending files and retains the completed batch',
      () async {
    final model = _Model();
    final container = ProviderContainer(overrides: [
      settingsProvider.overrideWith((ref) => _Settings()),
      cleanerScannerProvider.overrideWithValue(_Scanner()),
      cleanerAiAdvisorProvider.overrideWithValue(
        LlmCleanerAiAdvisor(
            llmService: model, minBatchSize: 1, maxBatchSize: 1),
      ),
    ]);
    addTearDown(container.dispose);
    final notifier = container.read(cleanerProvider.notifier);
    final running = notifier.analyze();
    await model.started.future;
    notifier.requestStopAnalyze();
    model.release.complete();
    await running;
    final paused = container.read(cleanerProvider);
    expect(paused.canContinueAnalyze, isTrue);
    expect(paused.processedCandidates, 1);
    expect(paused.runResult!.items[1].finalDecision, CleanerDecision.keep);

    await notifier.continueAnalyze();
    final done = container.read(cleanerProvider);
    expect(done.canContinueAnalyze, isFalse);
    expect(done.processedBatches, 3);
    expect(done.totalBatches, 3);
    expect(done.processedCandidates, 3);
    expect(done.runResult!.items.first, same(paused.runResult!.items.first));
    expect(done.runResult!.items[1].finalDecision, CleanerDecision.keep);
    expect(model.requests, 3);
  });
}
