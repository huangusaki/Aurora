import 'package:aurora/l10n/app_localizations.dart';
import 'package:aurora/shared/services/llm_transport_mode.dart';
import 'package:fluent_ui/fluent_ui.dart';

class GeminiNativeToolsFields extends StatelessWidget {
  const GeminiNativeToolsFields(
      {super.key, required this.value, required this.onChanged});

  final GeminiNativeToolsConfig value;
  final ValueChanged<GeminiNativeToolsConfig> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    Widget toggle(String label, bool checked, ValueChanged<bool> change) =>
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(children: [
            Expanded(child: Text(label)),
            ToggleSwitch(checked: checked, onChanged: change)
          ]),
        );
    void update({bool? googleSearch, bool? urlContext, bool? codeExecution}) {
      onChanged(GeminiNativeToolsConfig(
        googleSearch: googleSearch ?? value.googleSearch,
        urlContext: urlContext ?? value.urlContext,
        codeExecution: codeExecution ?? value.codeExecution,
      ));
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      toggle(l10n.geminiNativeGoogleSearch, value.googleSearch,
          (v) => update(googleSearch: v)),
      toggle(l10n.geminiNativeUrlContext, value.urlContext,
          (v) => update(urlContext: v)),
      toggle(l10n.geminiNativeCodeExecution, value.codeExecution,
          (v) => update(codeExecution: v)),
      const SizedBox(height: 8),
      Text(l10n.geminiNativeSearchDisablesLegacySearch,
          style: FluentTheme.of(context).typography.caption),
    ]);
  }
}
