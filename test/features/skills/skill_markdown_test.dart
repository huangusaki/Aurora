import 'dart:io';

import 'package:aurora/features/skills/data/skill_parser.dart';
import 'package:aurora/features/skills/presentation/skill_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
      'editing targets the displayed file and reports actual filesystem failures',
      () async {
    final directory = await Directory.systemTemp.createTemp('aurora-skill-');
    addTearDown(() => directory.delete(recursive: true));
    final localized = File('${directory.path}/SKILL_en.md');
    const content = '''---
name: Example
tools:
  - name: sample
    input_examples:
      - argument: [one, two]
      - invalid-example
---
Original''';
    await localized.writeAsString(content);
    final skill = (await SkillParser.parse(directory, language: 'en'))!;
    expect(skill.tools.single.inputExamples, [
      {
        'argument': ['one', 'two']
      }
    ]);
    final notifier = SkillNotifier();
    addTearDown(notifier.dispose);
    expect(await notifier.getSkillMarkdown(skill), content);
    await notifier.saveSkill(skill, 'Edited', language: 'en');
    expect(await localized.readAsString(), 'Edited');
    expect(await File('${directory.path}/SKILL.md').exists(), isFalse);
    await localized.delete();
    await expectLater(
        notifier.getSkillMarkdown(skill), throwsA(isA<FileSystemException>()));
    await Directory(localized.path).create();
    await expectLater(notifier.saveSkill(skill, 'Unsaved'),
        throwsA(isA<FileSystemException>()));
  });
}
