import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:aurora/features/settings/data/chat_preset_entity.dart';
import 'package:aurora/features/settings/data/provider_config_entity.dart';
import 'package:aurora/features/settings/data/settings_storage.dart';
import 'package:aurora/features/settings/presentation/provider_config_dialog.dart';
import 'package:aurora/features/settings/presentation/settings_provider.dart';
import 'package:aurora/l10n/app_localizations.dart';
import 'package:aurora/shared/riverpod_legacy.dart';
import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter_test/flutter_test.dart';

class _DelayedStorage extends Fake implements SettingsStorage {
  final temperatures = <String>[];
  final writes = <Completer<void>>[];

  @override
  Future<List<ChatPresetEntity>> loadChatPresets() async => [];

  @override
  Future<AppSettingsEntity?> loadAppSettings() async => null;

  @override
  Future<void> saveProvider(ProviderConfigEntity entity) {
    final models = jsonDecode(entity.modelSettingsJson!);
    temperatures.add(
        models['model']['_aurora_generation_config']['temperature'] as String);
    final write = Completer<void>();
    writes.add(write);
    return write.future;
  }
}

void main() {
  testWidgets(
      'Save drains later edits and retries a failed write before closing',
      (tester) async {
    final provider = ProviderConfig(id: 'test', name: 'Test');
    final storage = _DelayedStorage();
    await tester.pumpWidget(ProviderScope(
      overrides: [
        settingsProvider.overrideWith((_) => SettingsNotifier(
            storage: storage,
            initialProviders: [provider],
            initialActiveId: provider.id))
      ],
      child: FluentApp(
        localizationsDelegates: const [
          FluentLocalizations.delegate,
          ...AppLocalizations.localizationsDelegates
        ],
        home: Builder(
            builder: (context) => Button(
                child: const Text('Open'),
                onPressed: () => showDialog<void>(
                    context: context,
                    builder: (_) => ProviderConfigDialog(
                        provider: provider, modelName: 'model')))),
      ),
    ));
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    final field = find.byType(EditableText).first;
    final save = find.text('Save');
    await tester.enterText(field, '0.2');
    await tester.tap(save);
    await tester.pump();
    expect(storage.temperatures, ['0.2']);
    await tester.enterText(field, '0.8');
    storage.writes.first.complete();
    await tester.pump();
    expect(storage.temperatures, ['0.2', '0.8']);
    storage.writes.last
        .completeError(const FileSystemException('write failed'));
    await tester.pump();
    expect(find.text('Could not save settings. Please try again.'),
        findsOneWidget);
    await tester.tap(save);
    await tester.pump();
    expect(storage.temperatures, ['0.2', '0.8', '0.8']);
    storage.writes.last.complete();
    await tester.pumpAndSettle();
    expect(find.byType(ProviderConfigDialog), findsNothing);
    expect(find.text('Open'), findsOneWidget);
  });
}
