import 'dart:async';
import 'dart:convert';
import 'package:aurora/shared/theme/aurora_icons.dart';
import 'package:fluent_ui/fluent_ui.dart';
import 'package:aurora/shared/riverpod_legacy.dart';
import 'package:aurora/l10n/app_localizations.dart';
import 'package:aurora/shared/widgets/aurora_dropdown.dart';
import 'package:aurora/shared/services/llm_transport_mode.dart';
import 'package:aurora/shared/services/model_capability_registry.dart';
import 'gemini_native_tools_fields.dart';
import 'settings_config_draft.dart';
import 'settings_provider.dart';

class ProviderConfigDialog extends ConsumerStatefulWidget {
  final ProviderConfig provider;
  final String? modelName;

  const ProviderConfigDialog(
      {super.key, required this.provider, this.modelName});

  @override
  ConsumerState<ProviderConfigDialog> createState() =>
      _ProviderConfigDialogState();
}

class _ProviderConfigDialogState extends ConsumerState<ProviderConfigDialog> {
  late final SettingsConfigDraft _draft;
  late GeminiNativeToolsConfig _nativeTools;
  late List<String> _globalExcludeModels;
  bool _isDirty = false;
  Future<bool>? _pendingCommit;
  bool _saveFailed = false;

  @override
  void initState() {
    super.initState();
    final provider = widget.provider;
    final modelName = widget.modelName;
    final settings = modelName == null
        ? provider.globalSettings
        : provider.modelSettings[modelName] ?? {};
    _draft = SettingsConfigDraft.fromSettings(settings);
    _nativeTools = resolveGeminiNativeToolsFromSettings(settings);
    _globalExcludeModels = provider.globalExcludeModels;
  }

  @override
  void dispose() {
    _draft.dispose();
    super.dispose();
  }

  void _change(VoidCallback edit) {
    setState(() {
      edit();
      _isDirty = true;
    });
  }

  Future<bool> _commitDraftIfNeeded() =>
      _pendingCommit ??= _flushDraft().whenComplete(() {
        _pendingCommit = null;
      });

  Future<bool> _flushDraft() async {
    try {
      while (mounted && _isDirty) {
        _isDirty = false;
        final settings = _draft.buildSettings();
        final notifier = ref.read(settingsProvider.notifier);
        final modelName = widget.modelName;
        if (modelName == null) {
          await notifier.updateProvider(
            id: widget.provider.id,
            globalSettings: settings,
            globalExcludeModels: _globalExcludeModels,
          );
        } else {
          await notifier.updateModelSettings(
            providerId: widget.provider.id,
            modelName: modelName,
            settings: withGeminiNativeTools(settings, _nativeTools),
          );
        }
      }
      if (mounted && _saveFailed) setState(() => _saveFailed = false);
      return true;
    } catch (error) {
      debugPrint('Could not save provider settings: $error');
      _isDirty = true;
      if (mounted) setState(() => _saveFailed = true);
      return false;
    }
  }

  Future<void> _saveAndClose() async {
    final saved = await _commitDraftIfNeeded();
    if (saved && mounted && ModalRoute.of(context)?.isCurrent == true) {
      Navigator.pop(context);
    }
  }

  Widget _numberField(
      String label, String hint, TextEditingController controller) {
    return InfoLabel(
      label: label,
      child: Focus(
        canRequestFocus: false,
        onFocusChange: (focused) {
          if (!focused) unawaited(_commitDraftIfNeeded());
        },
        child: TextBox(
          controller: controller,
          placeholder: hint,
          onChanged: (_) => _isDirty = true,
          onSubmitted: (_) => unawaited(_commitDraftIfNeeded()),
          onTapOutside: (_) => unawaited(_commitDraftIfNeeded()),
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    String? subtitle,
    required IconData icon,
    Widget? headerAction,
    Widget? child,
  }) {
    final theme = FluentTheme.of(context);
    return Card(
      padding: const EdgeInsets.all(16),
      borderRadius: BorderRadius.circular(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: theme.accentColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: theme.accentColor, size: 20),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.typography.bodyStrong),
                    if (subtitle != null)
                      Text(subtitle,
                          style: theme.typography.caption
                              ?.copyWith(color: Colors.grey)),
                  ],
                ),
              ),
              if (headerAction != null) headerAction,
            ],
          ),
          if (child != null) child,
        ],
      ),
    );
  }

  Widget _buildParamItem(String key, dynamic value, FluentThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.resources.dividerStrokeColorDefault),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: theme.resources.controlFillColorSecondary,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(key,
                style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 13,
                    fontWeight: FontWeight.w600)),
          ),
          const SizedBox(width: 12),
          const Icon(AuroraIcons.chevronRight, size: 10, color: Colors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              formatSettingsParamValue(value),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  color: theme.resources.textFillColorSecondary,
                  fontFamily: 'monospace'),
            ),
          ),
          IconButton(
            icon: const Icon(AuroraIcons.edit, size: 14),
            onPressed: () => _editParam(key, value),
          ),
          IconButton(
            icon: Icon(AuroraIcons.delete,
                size: 14, color: Colors.red.withValues(alpha: 0.8)),
            onPressed: () => _change(
                () => _draft.customParams = _draft.customParams..remove(key)),
          ),
        ],
      ),
    );
  }

  Future<void> _editParam([String? key, dynamic value]) async {
    final entry = await showDialog<MapEntry<String, dynamic>>(
      context: context,
      builder: (context) =>
          _AddParamDialog(initialKey: key, initialValue: value),
    );
    if (entry == null || !mounted) return;
    final params = _draft.customParams..remove(key);
    params[entry.key] = entry.value;
    _change(() => _draft.customParams = params);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = FluentTheme.of(context);

    final modelName = widget.modelName;
    final customParams = _draft.customParams;

    return ContentDialog(
      constraints: const BoxConstraints(maxWidth: 600, maxHeight: 800),
      title:
          Text('${modelName ?? l10n.globalConfig} - ${widget.provider.name}'),
      content: SingleChildScrollView(
        child: Column(
          children: [
            if (_saveFailed)
              InfoBar(
                  title: Text(l10n.settingsSaveFailed),
                  severity: InfoBarSeverity.error),
            if (modelName == null) ...[
              _buildSectionCard(
                title: l10n.excludedModels,
                subtitle: l10n.excludedModelsHint,
                icon: AuroraIcons.blocked,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    AutoSuggestBox<String>(
                      placeholder: l10n.enterModelNameHint,
                      items: widget.provider.models
                          .map((e) => AutoSuggestBoxItem(value: e, label: e))
                          .toList(),
                      onSelected: (item) {
                        if (item.value != null &&
                            !_globalExcludeModels.contains(item.value!)) {
                          _change(() => _globalExcludeModels = [
                                ..._globalExcludeModels,
                                item.value!
                              ]);
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    if (_globalExcludeModels.isNotEmpty)
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _globalExcludeModels.map((model) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.red.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                  color: Colors.red.withValues(alpha: 0.3)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(model),
                                const SizedBox(width: 4),
                                IconButton(
                                  icon: Icon(AuroraIcons.close,
                                      size: 10, color: Colors.red),
                                  onPressed: () {
                                    _change(() => _globalExcludeModels =
                                        _globalExcludeModels
                                            .where((e) => e != model)
                                            .toList());
                                  },
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ] else if (widget.provider.providerFamily ==
                ProviderModelFamily.geminiNative) ...[
              _buildSectionCard(
                title: l10n.geminiNativeTools,
                subtitle: l10n.geminiNativeToolsSubtitle,
                icon: AuroraIcons.skills,
                child: Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: GeminiNativeToolsFields(
                      value: _nativeTools,
                      onChanged: (v) => _change(() => _nativeTools = v)),
                ),
              ),
              const SizedBox(height: 16),
            ],

            _buildSectionCard(
              title: l10n.thinkingConfig,
              icon: AuroraIcons.lightbulb,
              headerAction: ToggleSwitch(
                checked: _draft.thinkingEnabled,
                onChanged: (v) => _change(() => _draft.thinkingEnabled = v),
              ),
              child: _draft.thinkingEnabled
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        const Divider(),
                        const SizedBox(height: 16),
                        _numberField(
                            l10n.thinkingBudget,
                            l10n.thinkingBudgetHint,
                            _draft.thinkingBudgetController),
                        const SizedBox(height: 12),
                        InfoLabel(
                          label: l10n.transmissionMode,
                          child: AuroraFluentDropdownField<String>(
                            value: _draft.thinkingMode,
                            options: [
                              AuroraDropdownOption(
                                value: 'auto',
                                label: l10n.modeAuto,
                              ),
                              AuroraDropdownOption(
                                value: 'extra_body',
                                label: l10n.modeExtraBody,
                              ),
                              AuroraDropdownOption(
                                value: 'reasoning_effort',
                                label: l10n.modeReasoningEffort,
                              ),
                            ],
                            onChanged: (v) {
                              if (v != null) {
                                _change(() => _draft.thinkingMode = v);
                              }
                            },
                          ),
                        ),
                      ],
                    )
                  : null,
            ),

            const SizedBox(height: 16),

            // Generation Configuration Card
            _buildSectionCard(
              title: l10n.generationConfig,
              icon: AuroraIcons.settings,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  _numberField(l10n.temperature, l10n.temperatureHint,
                      _draft.temperatureController),
                  const SizedBox(height: 12),
                  _numberField(l10n.maxTokens, l10n.maxTokensHint,
                      _draft.maxTokensController),
                  const SizedBox(height: 12),
                  _numberField(l10n.contextLength, l10n.contextLengthHint,
                      _draft.contextLengthController),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Custom Parameters Card
            _buildSectionCard(
              title: l10n.customParams,
              subtitle: modelName == null ? null : l10n.paramsHigherPriority,
              icon: AuroraIcons.edit,
              headerAction: IconButton(
                icon: const Icon(AuroraIcons.add),
                onPressed: () => _editParam(),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  if (customParams.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        l10n.noCustomParams,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    )
                  else
                    ...customParams.entries.map((e) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: _buildParamItem(e.key, e.value, theme),
                      );
                    }),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        Button(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _saveAndClose,
          child: Text(l10n.save),
        ),
      ],
    );
  }
}

class _AddParamDialog extends StatefulWidget {
  final String? initialKey;
  final dynamic initialValue;
  const _AddParamDialog({this.initialKey, this.initialValue});
  @override
  State<_AddParamDialog> createState() => _AddParamDialogState();
}

class _AddParamDialogState extends State<_AddParamDialog> {
  final _keyController = TextEditingController();
  final _valueController = TextEditingController();
  bool _invalidValue = false;
  SettingsParamValueType _type = SettingsParamValueType.string;

  @override
  void initState() {
    super.initState();
    if (widget.initialKey != null) {
      _keyController.text = widget.initialKey!;
      _type = detectSettingsParamValueType(widget.initialValue);
      if (_type == SettingsParamValueType.json) {
        _valueController.text = jsonEncode(widget.initialValue);
      } else {
        _valueController.text = widget.initialValue.toString();
      }
    }
  }

  @override
  void dispose() {
    _keyController.dispose();
    _valueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialKey != null;
    final l10n = AppLocalizations.of(context)!;
    final typeLabels = <SettingsParamValueType, String>{
      SettingsParamValueType.string: l10n.typeText,
      SettingsParamValueType.number: l10n.typeNumber,
      SettingsParamValueType.boolean: l10n.typeBoolean,
      SettingsParamValueType.json: l10n.typeJson,
    };

    return ContentDialog(
      title: Text(isEditing ? l10n.editParam : l10n.addCustomParam),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InfoLabel(
            label: l10n.paramKey,
            child: TextBox(
              controller: _keyController,
              placeholder: l10n.paramKeyPlaceholder,
            ),
          ),
          const SizedBox(height: 12),
          InfoLabel(
            label: l10n.typeLabel,
            child: AuroraFluentDropdownField<SettingsParamValueType>(
              value: _type,
              options: typeLabels.entries
                  .map(
                    (entry) => AuroraDropdownOption<SettingsParamValueType>(
                      value: entry.key,
                      label: entry.value,
                    ),
                  )
                  .toList(growable: false),
              onChanged: (v) => setState(() => _type = v!),
            ),
          ),
          const SizedBox(height: 12),
          InfoLabel(
            label: l10n.paramValue,
            child: TextBox(
              controller: _valueController,
              placeholder: _type == SettingsParamValueType.json
                  ? '{"key": "value"}'
                  : l10n.paramValue,
              onChanged: (_) {
                if (_invalidValue) setState(() => _invalidValue = false);
              },
              maxLines: _type == SettingsParamValueType.json ? 3 : 1,
            ),
          ),
          if (_invalidValue) Text(l10n.invalidParamValue),
        ],
      ),
      actions: [
        Button(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            final key = _keyController.text.trim();
            if (key.isEmpty) return;
            try {
              final value =
                  parseSettingsParamValue(_type, _valueController.text);
              Navigator.pop(context, MapEntry(key, value));
            } on FormatException {
              setState(() => _invalidValue = true);
            }
          },
          child: Text(isEditing ? l10n.save : l10n.add),
        ),
      ],
    );
  }
}
