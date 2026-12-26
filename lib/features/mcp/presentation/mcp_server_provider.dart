import 'package:aurora/shared/riverpod_legacy.dart';
import 'package:uuid/uuid.dart';

import '../data/mcp_server_storage.dart';
import '../domain/mcp_server_config.dart';
import 'mcp_config_queue.dart';

class McpServerState {
  final List<McpServerConfig> servers;
  final bool isLoading;
  final String? error;

  const McpServerState({
    this.servers = const [],
    this.isLoading = false,
    this.error,
  });

  McpServerState copyWith({
    List<McpServerConfig>? servers,
    bool? isLoading,
    String? error,
  }) {
    return McpServerState(
      servers: servers ?? this.servers,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class McpServerNotifier extends StateNotifier<McpServerState> {
  final McpServerStorage _storage = McpServerStorage();
  late final _queue = McpConfigQueue(_read);

  McpServerNotifier() : super(const McpServerState());

  // Read failures are displayed in state. An edit still receives the error.
  Future<void> load() => _queue.run().catchError((Object _) {});
  Future<void> refresh() => _queue.run(refresh: true).catchError((Object _) {});

  Future<void> _read() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final servers = await _storage.loadServers();
      state = state.copyWith(servers: servers, isLoading: false, error: null);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      rethrow;
    }
  }

  Future<void> addServer({
    required String name,
    McpServerTransport transport = McpServerTransport.stdio,
    String command = '',
    List<String> args = const [],
    String? cwd,
    Map<String, String> env = const {},
    String url = '',
    Map<String, String> headers = const {},
    bool enabled = true,
    bool runInShell = false,
  }) async {
    final id = const Uuid().v4();
    final server = McpServerConfig(
      id: id,
      name: name,
      enabled: enabled,
      transport: transport,
      command: command,
      args: args,
      cwd: cwd,
      env: env,
      runInShell: runInShell,
      url: url,
      headers: headers,
    );
    await _edit((servers) => [...servers, server]);
  }

  Future<void> updateServer(McpServerConfig server) => _edit(
      (servers) => [for (final s in servers) s.id == server.id ? server : s]);

  Future<void> deleteServer(String id) => _edit((servers) => [
        for (final s in servers)
          if (s.id != id) s
      ]);

  Future<void> toggleEnabled(String id, bool enabled) => _edit((servers) => [
        for (final s in servers) s.id == id ? s.copyWith(enabled: enabled) : s,
      ]);

  Future<void> _edit(
          List<McpServerConfig> Function(List<McpServerConfig>) edit) =>
      _queue.run(edit: () async {
        final next = edit(state.servers);
        await _storage.saveServers(next);
        state = state.copyWith(servers: next);
      });
}

final mcpServerProvider =
    StateNotifierProvider<McpServerNotifier, McpServerState>((ref) {
  return McpServerNotifier();
});
