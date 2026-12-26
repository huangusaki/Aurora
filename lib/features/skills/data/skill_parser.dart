import 'dart:io';
import 'package:yaml/yaml.dart';
import '../domain/skill_entity.dart';

class SkillParser {
  static Future<Skill?> parse(Directory directory, {String? language}) async {
    File skillMdFile;

    if (language != null && language.isNotEmpty) {
      final langFile = File('${directory.path}/SKILL_$language.md');
      if (await langFile.exists()) {
        skillMdFile = langFile;
      } else {
        skillMdFile = File('${directory.path}/SKILL.md');
      }
    } else {
      skillMdFile = File('${directory.path}/SKILL.md');
    }

    if (!await skillMdFile.exists()) return null;

    final content = await skillMdFile.readAsString();

    final frontmatterMatch =
        RegExp(r'^\s*---\s*\r?\n([\s\S]*?)\s*---\s*(?:\r?\n|$)')
            .firstMatch(content);
    if (frontmatterMatch == null) return null;

    final yamlString = frontmatterMatch.group(1) ?? '';
    final instructions = content.substring(frontmatterMatch.end).trim();

    final document = loadYaml(yamlString);
    if (document is! YamlMap) return null;
    final yaml = _normalizeYaml(document) as Map<String, dynamic>;

    final id = yaml['id']?.toString() ??
        directory.path.split(Platform.pathSeparator).last;
    final parsedName = yaml['name']?.toString().trim() ?? '';
    final name = parsedName.isNotEmpty ? parsedName : id;
    final description = yaml['description']?.toString() ?? '';
    final isEnabled = yaml['enabled'] is bool ? yaml['enabled'] as bool : true;
    final isLocked = yaml['locked'] is bool ? yaml['locked'] as bool : false;
    final forAI = yaml['for_ai'] is bool ? yaml['for_ai'] as bool : true;
    final platforms = yaml['platforms'];

    // Parse tools if any
    final tools = <SkillTool>[];
    final toolList = yaml['tools'];
    if (toolList is List) {
      for (final toolData in toolList.whereType<Map<String, dynamic>>()) {
        // Standard fields
        final tName = toolData['name']?.toString() ?? '';
        final tDesc = toolData['description']?.toString() ?? '';
        final tSchemaRaw = toolData['input_schema'];
        final tSchema = tSchemaRaw is Map<String, dynamic>
            ? tSchemaRaw
            : <String, dynamic>{};
        final tType = toolData['type']?.toString() ?? 'shell';
        final tCommand = toolData['command']?.toString() ?? '';

        final inputExamples =
            (toolData['input_examples'] ?? toolData['examples'] ?? []);
        final parsedExamples = inputExamples is List
            ? inputExamples.whereType<Map<String, dynamic>>().toList()
            : <Map<String, dynamic>>[];

        // Everything else goes to extra
        final extra = Map<String, dynamic>.from(toolData)
          ..remove('name')
          ..remove('description')
          ..remove('input_schema')
          ..remove('type')
          ..remove('command')
          ..remove('input_examples')
          ..remove('examples');

        tools.add(SkillTool(
          name: tName,
          description: tDesc,
          inputSchema: tSchema,
          type: tType,
          command: tCommand,
          extra: extra,
          inputExamples: parsedExamples,
        ));
      }
    }

    return Skill(
      id: id,
      name: name,
      description: description,
      instructions: instructions,
      tools: tools,
      metadata: yaml,
      markdownPath: skillMdFile.path,
      path: directory.path,
      isEnabled: isEnabled,
      isLocked: isLocked,
      forAI: forAI,
      platforms: platforms is List
          ? platforms.map((e) => e.toString()).toList()
          : ['all'],
    );
  }

  static dynamic _normalizeYaml(dynamic value) {
    if (value is YamlMap) {
      return <String, dynamic>{
        for (final entry in value.entries)
          entry.key.toString(): _normalizeYaml(entry.value)
      };
    }
    if (value is YamlList) return value.map(_normalizeYaml).toList();
    return value;
  }
}
