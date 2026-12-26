part of 'chat_provider.dart';

class ChatSessionManager {
  final Map<String, ChatNotifier> _cache = {};
  final _sessionChanges = StreamController<String>.broadcast(sync: true);
  final ChatStorage _storage;
  final Ref _ref;
  ChatSessionManager(this._ref, this._storage);
  ChatNotifier getOrCreate(String sessionId) {
    if (!_cache.containsKey(sessionId)) {
      final chat = ChatNotifier(
        ref: _ref,
        storage: _storage,
        sessionId: sessionId,
        onSessionCreated: (newId) {
          if (_cache.containsKey(sessionId)) {
            _cache[newId] = _cache.remove(sessionId)!;
          }
          _sessionChanges.add(sessionId);
          _sessionChanges.add(newId);
          // Restore missing navigation and session list refresh
          _ref.read(sessionsProvider.notifier).loadSessions();
          _ref.read(selectedHistorySessionIdProvider.notifier).state = newId;
        },
      );
      _cache[sessionId] = chat;
      _sessionChanges.add(sessionId);
    }
    return _cache[sessionId]!;
  }

  void resetSession(String sessionId) {
    _cache.remove(sessionId)?.dispose();
    _sessionChanges.add(sessionId);
  }

  void disposeAll() {
    for (final notifier in _cache.values) {
      notifier.dispose();
    }
    _cache.clear();
    _sessionChanges.close();
  }

  void _watchSessionEntry(String sessionId, Ref ref) {
    final subscription = _sessionChanges.stream
        .where((changedId) => changedId == sessionId)
        .listen((_) => ref.invalidateSelf());
    ref.onDispose(subscription.cancel);
  }
}
