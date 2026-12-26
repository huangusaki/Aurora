import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:aurora/features/knowledge/data/knowledge_storage.dart';
import 'package:aurora/features/knowledge/presentation/knowledge_provider.dart';
import 'package:aurora/features/studio/presentation/novel/novel_provider.dart';
import 'package:aurora/features/studio/presentation/novel/novel_state.dart';
import 'package:aurora/shared/riverpod_legacy.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

class _TestPaths extends PathProviderPlatform {
  _TestPaths(this.directory);
  final Directory directory;

  @override
  Future<String?> getApplicationSupportPath() async => directory.path;
}

class _SlowBinding extends Fake implements KnowledgeStorage {
  final started = Completer<void>();
  final release = Completer<void>();

  @override
  Future<String> ensureProjectBase({
    required String projectId,
    required String projectName,
    String? existingBaseId,
  }) async {
    if (!started.isCompleted) {
      started.complete();
      await release.future;
    }
    return 'base-$projectId';
  }
}

void main() {
  test('unreadable projects survive edits; save and load can be retried',
      () async {
    final directory = await Directory.systemTemp.createTemp('aurora-novel-');
    final previousPaths = PathProviderPlatform.instance;
    PathProviderPlatform.instance = _TestPaths(directory);
    final knowledge = _SlowBinding();
    final container = ProviderContainer(overrides: [
      knowledgeStorageProvider.overrideWithValue(knowledge),
    ]);
    addTearDown(() async {
      container.dispose();
      PathProviderPlatform.instance = previousPaths;
      await directory.delete(recursive: true);
    });
    final file = File('${directory.path}/novel_writing_state.json');
    await file.writeAsString('broken JSON');
    final notifier = container.read(novelProvider.notifier);
    await notifier.loadState();
    expect(
        container.read(novelProvider).fileStatus, NovelFileStatus.loadFailed);
    notifier.createProject('cannot replace the original');
    await notifier.retrySave();
    expect(await file.readAsString(), 'broken JSON');

    await file.writeAsString('{}');
    await notifier.loadState();
    expect(container.read(novelProvider).fileStatus, NovelFileStatus.ready);

    // A directory at the destination makes replacement fail on every platform.
    await file.delete();
    final obstruction = await Directory(file.path).create();
    notifier.toggleReviewMode(false);
    await notifier.retrySave();
    expect(
        container.read(novelProvider).fileStatus, NovelFileStatus.saveFailed);
    expect(container.read(novelProvider).isReviewEnabled, isFalse);
    await obstruction.delete();
    final firstSave = notifier.retrySave();
    notifier.toggleReviewMode(true);
    await Future.wait([firstSave, notifier.retrySave()]);
    expect(jsonDecode(await file.readAsString())['isReviewEnabled'], isTrue);
    expect(container.read(novelProvider).fileStatus, NovelFileStatus.ready);

    final project = NovelProject.create('Original');
    await file.writeAsString(
        jsonEncode(NovelWritingState(projects: [project]).toJson()));
    final loading = notifier.loadState();
    await knowledge.started.future;
    expect(container.read(novelProvider).fileStatus, NovelFileStatus.loading);
    notifier.createProject('Added while loading');
    knowledge.release.complete();
    await loading;
    await Future<void>.delayed(Duration.zero);
    expect(container.read(novelProvider).projects.map((p) => p.name),
        ['Original', 'Added while loading']);
    await notifier.retrySave();
  });
}
