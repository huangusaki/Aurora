import 'package:aurora/features/chat/data/chat_storage.dart';
import 'package:aurora/features/chat/presentation/chat_provider.dart';
import 'package:aurora/shared/riverpod_legacy.dart';
import 'package:flutter_test/flutter_test.dart';

class _UnusedStorage extends Fake implements ChatStorage {}

void main() {
  test(
      'changes notify the active session and leave unrelated sessions untouched',
      () async {
    final container = ProviderContainer(overrides: [
      chatStorageProvider.overrideWithValue(_UnusedStorage()),
    ]);
    addTearDown(container.dispose);
    var unrelatedUpdates = 0;
    container.listen(
        chatSessionStateProvider('unopened'), (_, __) => unrelatedUpdates++);
    final notifier = container.read(chatSessionNotifierProvider('new_chat'));
    container.listen(chatSessionStateProvider('new_chat'), (_, __) {});
    notifier.setAutoScrollEnabled(false);
    await container.pump();
    expect(
        container
            .read(chatSessionStateProvider('new_chat'))
            ?.isAutoScrollEnabled,
        isFalse);
    expect(container.read(chatSessionStateProvider('unopened')), isNull);
    expect(unrelatedUpdates, 0);
    container.read(chatSessionManagerProvider).resetSession('new_chat');
    expect(container.read(chatSessionNotifierProvider('new_chat')),
        isNot(same(notifier)));
    expect(
        container
            .read(chatSessionStateProvider('new_chat'))
            ?.isAutoScrollEnabled,
        isTrue);
  });
}
