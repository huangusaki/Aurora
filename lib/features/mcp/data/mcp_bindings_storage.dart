import 'dart:convert';
import 'dart:io';

import 'package:aurora/shared/utils/atomic_file.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class McpBindingsData {
  final Map<String, List<String>> assistant;
  final Map<String, List<String>> session;

  const McpBindingsData({
    this.assistant = const {},
    this.session = const {},
  });
}

class McpBindingsStorage {
  static const int currentVersion = 1;

  Future<File> get _configFile async {
    final dir = await getApplicationSupportDirectory();
    return File(p.join(dir.path, 'mcp_bindings.json'));
  }

  Future<McpBindingsData> load() async {
    final file = await _configFile;
    final String content;
    try {
      content = await file.readAsString();
    } on PathNotFoundException {
      return const McpBindingsData();
    }
    final decoded = jsonDecode(content);
    if (decoded is! Map ||
        decoded['assistant'] is! Map ||
        decoded['session'] is! Map) {
      throw const FormatException('Invalid MCP bindings');
    }
    return McpBindingsData(
      assistant: _parseOverrides(decoded['assistant'] as Map),
      session: _parseOverrides(decoded['session'] as Map),
    );
  }

  Map<String, List<String>> _parseOverrides(Map value) {
    final result = <String, List<String>>{};
    for (final entry in value.entries) {
      final key = entry.key.toString().trim();
      if (key.isEmpty) throw const FormatException('Invalid MCP binding ID');
      final rawList = entry.value;
      if (rawList is! List) {
        throw const FormatException('Invalid MCP binding selection');
      }
      final ids = rawList
          .map((e) => e.toString().trim())
          .where((s) => s.isNotEmpty)
          .toList(growable: false);
      result[key] = ids;
    }
    return result;
  }

  Future<void> save(McpBindingsData data) async {
    final payload = const JsonEncoder.withIndent('  ').convert({
      'version': currentVersion,
      'assistant': data.assistant,
      'session': data.session,
    });

    await writeAtomicText(await _configFile, payload);
  }
}
