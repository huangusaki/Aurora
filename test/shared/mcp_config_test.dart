import 'dart:convert';
import 'dart:io';

import 'package:aurora/features/mcp/data/mcp_bindings_storage.dart';
import 'package:aurora/features/mcp/data/mcp_server_storage.dart';
import 'package:aurora/features/mcp/presentation/mcp_bindings_provider.dart';
import 'package:aurora/features/mcp/presentation/mcp_server_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

class _Paths extends PathProviderPlatform {
  _Paths(this.path);
  final String path;
  @override
  Future<String?> getApplicationSupportPath() async => path;
}

void main() {
  test('MCP edits preserve damaged files and serialize concurrent changes',
      () async {
    final dir = await Directory.systemTemp.createTemp('aurora-mcp-');
    final previous = PathProviderPlatform.instance;
    PathProviderPlatform.instance = _Paths(dir.path);
    final servers = McpServerNotifier();
    final bindings = McpBindingsNotifier();
    addTearDown(() async {
      servers.dispose();
      bindings.dispose();
      PathProviderPlatform.instance = previous;
      await dir.delete(recursive: true);
    });
    final file = File('${dir.path}/mcp_servers.json');
    await file.writeAsString('broken');
    await servers.load();
    await expectLater(
        servers.addServer(name: 'x', command: 'x'), throwsFormatException);
    expect(await file.readAsString(), 'broken');
    await file.delete();
    await Future.wait([
      servers.addServer(name: 'x', command: 'x'),
      servers.addServer(name: 'y', command: 'y')
    ]);
    expect((await McpServerStorage().loadServers()).map((s) => s.name),
        ['x', 'y']);
    final selections = File('${dir.path}/mcp_bindings.json');
    await selections.writeAsString('{}');
    await expectLater(
        bindings.setFollowing(McpBindingScope.session, 'a', false, []),
        throwsFormatException);
    await bindings.migrateSessionOverride(
        fromSessionId: 'new_chat', toSessionId: 'a');
    expect(
        bindings.resolveEffectiveServers(
            configuredServers: await McpServerStorage().loadServers(),
            sessionId: 'a'),
        isEmpty);
    expect(jsonDecode(await selections.readAsString()), isEmpty);
    await selections.delete();
    const scope = McpBindingScope.session;
    await Future.wait([
      bindings.setFollowing(scope, 'a', false, []),
      bindings.toggleServer(scope, 'a', 'x', true, {'x', 'y'}),
      bindings.toggleServer(scope, 'a', 'y', true, {'x', 'y'}),
    ]);
    expect((await McpBindingsStorage().load()).session['a'], ['x', 'y']);
    await selections.delete();
    final blocked = await Directory(selections.path).create();
    await expectLater(bindings.setFollowing(scope, 'a', true, []),
        throwsA(isA<FileSystemException>()));
    expect(bindings.sessionOverride('a'), ['x', 'y']);
    await blocked.delete();
    await bindings.setFollowing(scope, 'a', true, []);
    expect((await McpBindingsStorage().load()).session, isEmpty);
  });
}
