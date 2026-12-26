import 'package:aurora/l10n/app_localizations.dart';
import 'package:aurora/shared/riverpod_legacy.dart';
import 'package:flutter/material.dart';

import 'novel_provider.dart';
import 'novel_state.dart';

class NovelStorageView extends ConsumerWidget {
  const NovelStorageView({super.key, required this.child, this.onBack});

  final Widget child;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(novelProvider.select((state) => state.fileStatus));
    final notifier = ref.read(novelProvider.notifier);
    final l10n = AppLocalizations.of(context)!;
    if (status == NovelFileStatus.loadFailed ||
        status == NovelFileStatus.loading) {
      return Scaffold(
        appBar: AppBar(
            leading: BackButton(onPressed: onBack),
            title: Text(l10n.novelWriting)),
        body: Center(
          child: status == NovelFileStatus.loading
              ? const CircularProgressIndicator()
              : Column(mainAxisSize: MainAxisSize.min, children: [
                  Text(l10n.novelLoadFailed),
                  TextButton(
                      onPressed: notifier.loadState, child: Text(l10n.retry)),
                ]),
        ),
      );
    }
    return Column(children: [
      if (status == NovelFileStatus.saveFailed)
        SafeArea(
          bottom: false,
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Flexible(child: Text(l10n.novelSaveFailed)),
            TextButton(onPressed: notifier.retrySave, child: Text(l10n.retry)),
          ]),
        ),
      Expanded(child: child),
    ]);
  }
}
