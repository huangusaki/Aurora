import 'package:aurora/shared/riverpod_legacy.dart';
import 'package:aurora/shared/utils/platform_utils.dart';

import '../data/mcp_bindings_storage.dart';
import '../domain/mcp_server_config.dart';
import 'mcp_config_queue.dart';

class McpBindingsState {
  final Map<String, List<String>> assistantOverrides;
  final Map<String, List<String>> sessionOverrides;
  final bool isLoading;
  final String? error;

  const McpBindingsState({
    this.assistantOverrides = const {},
    this.sessionOverrides = const {},
    this.isLoading = false,
    this.error,
  });

  McpBindingsState copyWith({
    Map<String, List<String>>? assistantOverrides,
    Map<String, List<String>>? sessionOverrides,
    bool? isLoading,
    String? error,
  }) {
    return McpBindingsState(
      assistantOverrides: assistantOverrides ?? this.assistantOverrides,
      sessionOverrides: sessionOverrides ?? this.sessionOverrides,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

enum McpBindingScope { assistant, session }

class McpBindingsNotifier extends StateNotifier<McpBindingsState> {
  final McpBindingsStorage _storage = McpBindingsStorage();
  late final _queue = McpConfigQueue(_read);

  McpBindingsNotifier() : super(const McpBindingsState(isLoading: true));

  // Read failures are displayed in state. An edit still receives the error.
  Future<void> load() => _queue.run().catchError((Object _) {});
  Future<void> refresh() => _queue.run(refresh: true).catchError((Object _) {});

  Future<void> _read() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final data = await _storage.load();
      state = state.copyWith(
        assistantOverrides: data.assistant,
        sessionOverrides: data.session,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      rethrow;
    }
  }

  List<String>? assistantOverride(String assistantId) {
    return state.assistantOverrides[assistantId];
  }

  List<String>? sessionOverride(String sessionId) {
    return state.sessionOverrides[sessionId];
  }

  Future<void> setFollowing(McpBindingScope scope, String id, bool follow,
          Iterable<String> defaults) =>
      _updateOverride(
          scope, id, (_) => follow ? null : (defaults.toList()..sort()));

  Future<void> toggleServer(McpBindingScope scope, String id, String serverId,
          bool enabled, Set<String> availableIds) =>
      _updateOverride(scope, id, (current) {
        if (current == null) return null;
        final next = current.where(availableIds.contains).toSet();
        if (enabled) {
          next.add(serverId);
        } else {
          next.remove(serverId);
        }
        return next.toList()..sort();
      });

  Future<void> _updateOverride(
    McpBindingScope scope,
    String id,
    List<String>? Function(List<String>? current) edit,
  ) =>
      _queue.run(edit: () async {
        final forSession = scope == McpBindingScope.session;
        final overrides = Map.of(
            forSession ? state.sessionOverrides : state.assistantOverrides);
        final next = edit(overrides[id]);
        if (next == null) {
          overrides.remove(id);
        } else {
          overrides[id] = next;
        }
        await _save(state.copyWith(
          sessionOverrides: forSession ? overrides : null,
          assistantOverrides: forSession ? null : overrides,
        ));
      });

  Future<void> migrateSessionOverride({
    required String fromSessionId,
    required String toSessionId,
  }) =>
      _queue.run(edit: () async {
        final from = state.sessionOverrides[fromSessionId];
        if (from == null || fromSessionId == toSessionId) return;
        final next = Map.of(state.sessionOverrides)..remove(fromSessionId);
        next.putIfAbsent(toSessionId, () => from);
        await _save(state.copyWith(sessionOverrides: next));
      }).catchError((Object error) {
        // Ordinary chat can continue with MCP disabled until its scope is known.
        state = state.copyWith(error: error.toString());
      });

  Future<void> _save(McpBindingsState next) async {
    await _storage.save(McpBindingsData(
      assistant: next.assistantOverrides,
      session: next.sessionOverrides,
    ));
    state = next;
  }

  List<McpServerConfig> resolveEffectiveServers({
    required List<McpServerConfig> configuredServers,
    required String sessionId,
    String? assistantId,
  }) {
    if (state.isLoading || state.error != null) return const [];
    final enabled =
        configuredServers.where((s) => s.enabled).toList(growable: false);

    final sessionIds = state.sessionOverrides[sessionId];
    List<String>? selectedIds;
    if (sessionIds != null) {
      selectedIds = sessionIds;
    } else if (assistantId != null) {
      selectedIds = state.assistantOverrides[assistantId];
    }

    Iterable<McpServerConfig> effective = enabled;
    if (selectedIds != null) {
      final idSet = selectedIds.toSet();
      effective = enabled.where((s) => idSet.contains(s.id));
    }

    if (PlatformUtils.isMobile) {
      effective =
          effective.where((s) => s.transport != McpServerTransport.stdio);
    }

    return effective.toList(growable: false);
  }
}

final mcpBindingsProvider =
    StateNotifierProvider<McpBindingsNotifier, McpBindingsState>((ref) {
  return McpBindingsNotifier();
});
