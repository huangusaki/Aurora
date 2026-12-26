part of 'chat_provider.dart';

final llmServiceProvider = Provider<LLMService>((ref) {
  final settings = ref.watch(settingsProvider);
  return ModelRoutedLlmService(settings);
});

final assistantMemoryServiceProvider = Provider<AssistantMemoryService>((ref) {
  final settingsStorage = ref.watch(settingsStorageProvider);
  final llmService = ref.watch(llmServiceProvider);
  final service = AssistantMemoryService(
      isar: settingsStorage.isar, llmService: llmService);
  ref.onDispose(service.dispose);
  return service;
});

final chatStorageProvider = Provider<ChatStorage>((ref) {
  final settingsStorage = ref.watch(settingsStorageProvider);
  return ChatStorage(settingsStorage);
});
final translationProvider =
    StateNotifierProvider<ChatNotifier, ChatState>((ref) {
  final storage = ref.watch(chatStorageProvider);
  return ChatNotifier(ref: ref, storage: storage, sessionId: 'translation');
});

final sessionsProvider =
    StateNotifierProvider<SessionsNotifier, SessionsState>((ref) {
  final storage = ref.watch(chatStorageProvider);
  return SessionsNotifier(ref, storage);
});
final selectedHistorySessionIdProvider = StateProvider<String?>((ref) => null);
final sessionRestoreInProgressProvider =
    StateProvider<bool>((ref) => PlatformUtils.isMobile);
final collapsedHistorySessionIdsProvider =
    StateProvider<Set<String>>((ref) => <String>{});
final isHistorySidebarVisibleProvider = StateProvider<bool>((ref) => true);
final sessionSearchQueryProvider = StateProvider<String>((ref) => '');

final isSidebarExpandedProvider = StateProvider<bool>((ref) => false);
final desktopActiveTabProvider = StateProvider<int>((ref) => 0);
final chatSessionManagerProvider = Provider<ChatSessionManager>((ref) {
  final storage = ref.watch(chatStorageProvider);
  final manager = ChatSessionManager(ref, storage);
  ref.onDispose(() => manager.disposeAll());
  return manager;
});
final historyChatProvider = Provider<ChatNotifier>((ref) {
  final sessionId = ref.watch(selectedHistorySessionIdProvider);
  return ref.watch(chatSessionNotifierProvider(sessionId ?? 'temp_empty'));
});
final chatSessionNotifierProvider =
    Provider.autoDispose.family<ChatNotifier, String>((ref, sessionId) {
  final manager = ref.watch(chatSessionManagerProvider);
  final notifier = manager.getOrCreate(sessionId);
  manager._watchSessionEntry(sessionId, ref);
  return notifier;
});

final chatSessionStateProvider = NotifierProvider.autoDispose
    .family<_SessionState, ChatState?, String>(_SessionState.new);

class _SessionState extends Notifier<ChatState?> {
  _SessionState(this.sessionId);
  final String sessionId;

  @override
  ChatState? build() {
    final manager = ref.watch(chatSessionManagerProvider);
    manager._watchSessionEntry(sessionId, ref);
    final chat = manager._cache[sessionId];
    if (chat == null) return null;
    ref.onDispose(
        chat.addListener((next) => state = next, fireImmediately: false));
    return chat.currentState;
  }
}
