import 'dart:convert';
import 'dart:io';

import 'package:aurora/shared/utils/atomic_file.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../domain/mcp_server_config.dart';

class McpServerStorage {
  static const int currentVersion = 2;

  Future<File> get _configFile async {
    final dir = await getApplicationSupportDirectory();
    return File(p.join(dir.path, 'mcp_servers.json'));
  }

  Future<List<McpServerConfig>> loadServers() async {
    final file = await _configFile;
    final String content;
    try {
      content = await file.readAsString();
    } on PathNotFoundException {
      return const [];
    }
    final decoded = jsonDecode(content);
    if (decoded is! Map || decoded['servers'] is! List) {
      throw const FormatException('Invalid MCP server list');
    }
    final version = int.tryParse(decoded['version']?.toString() ?? '1') ?? 1;
    final servers = <McpServerConfig>[];
    for (final item in decoded['servers'] as List) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Invalid MCP server');
      }
      var config = McpServerConfig.fromJson(item);
      if (version <= 1) {
        config = config.copyWith(transport: McpServerTransport.stdio);
      }
      final address = config.transport == McpServerTransport.http
          ? config.url
          : config.command;
      if (config.id.trim().isEmpty || address.trim().isEmpty) {
        throw const FormatException('Invalid MCP server');
      }
      servers.add(config);
    }
    return servers;
  }

  Future<void> saveServers(List<McpServerConfig> servers) async {
    final data = {
      'version': currentVersion,
      'servers': servers.map((s) => s.toJson()).toList(),
    };
    final payload = const JsonEncoder.withIndent('  ').convert(data);

    await writeAtomicText(await _configFile, payload);
  }
}
