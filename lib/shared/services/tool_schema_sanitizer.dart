import 'llm_transport_mode.dart';

class ToolSchemaSanitizer {
  static List<Map<String, dynamic>>? sanitizeToolsForTransportMode(
    List<Map<String, dynamic>>? tools,
    LlmTransportMode mode,
  ) {
    return tools?.map((tool) {
      final function = tool['function'];
      if (mode != LlmTransportMode.geminiNative ||
          tool['type'] != 'function' ||
          function is! Map) {
        return _copyJson(tool) as Map<String, dynamic>;
      }
      return {
        for (final entry in tool.entries)
          entry.key: entry.key != 'function'
              ? _copyJson(entry.value)
              : {
                  for (final field in function.entries)
                    field.key.toString(): field.key == 'parameters'
                        ? _geminiSchema(field.value)
                        : _copyJson(field.value),
                },
      };
    }).toList(growable: false);
  }

  // Filter schema keywords only at schema nodes. Property names and literal
  // values (such as examples and defaults) are supplied by the caller.
  static dynamic _geminiSchema(dynamic schema) {
    if (schema is! Map) return _copyJson(schema);
    final result = <String, dynamic>{};
    for (final field in schema.entries) {
      final key = field.key.toString();
      if (key.startsWith(r'$')) continue;
      final value = field.value;
      result[key] = switch (key) {
        'properties' ||
        'patternProperties' ||
        'dependentSchemas' when value is Map =>
          {
            for (final e in value.entries)
              e.key.toString(): _geminiSchema(e.value)
          },
        'anyOf' ||
        'allOf' ||
        'oneOf' ||
        'prefixItems' ||
        'items' when value is List =>
          value.map(_geminiSchema).toList(),
        'items' ||
        'additionalProperties' ||
        'contains' ||
        'not' ||
        'if' ||
        'then' ||
        'else' ||
        'propertyNames' ||
        'unevaluatedItems' ||
        'unevaluatedProperties' =>
          _geminiSchema(value),
        _ => _copyJson(value),
      };
    }
    return result;
  }

  static dynamic _copyJson(dynamic value) {
    if (value is Map) {
      return {
        for (final e in value.entries) e.key.toString(): _copyJson(e.value)
      };
    }
    if (value is List) return value.map(_copyJson).toList();
    return value;
  }
}
