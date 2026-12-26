import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:path/path.dart' as p;
import 'package:super_clipboard/super_clipboard.dart';
import 'package:uuid/uuid.dart';

import 'chat_utils.dart';

const _imageFormats = {
  Formats.png: 'png',
  Formats.jpeg: 'jpg',
  Formats.gif: 'gif',
  Formats.webp: 'webp',
  Formats.bmp: 'bmp',
  Formats.tiff: 'tiff',
};

Future<String?> _readImagePath(ClipboardReader reader) async {
  for (final entry in _imageFormats.entries) {
    if (!reader.canProvide(entry.key)) continue;
    final result = Completer<Uint8List?>();
    reader.getFile(entry.key, (file) => result.complete(file.readAll()),
        onError: result.completeError);
    Uint8List? bytes;
    try {
      bytes = await result.future
          .timeout(const Duration(seconds: 2), onTimeout: () => null);
    } catch (error) {
      debugPrint('Could not read clipboard image: $error');
      continue;
    }
    if (bytes == null || bytes.isEmpty) continue;
    final dir = await getAttachmentsDir();
    final file =
        File(p.join(dir.path, 'paste_${const Uuid().v4()}.${entry.value}'));
    await file.writeAsBytes(bytes);
    return file.path;
  }

  if (reader.canProvide(Formats.fileUri)) {
    final uri = await reader.readValue(Formats.fileUri);
    if (uri != null && uri.isScheme('file')) {
      final path = uri.toFilePath();
      if (const {
        '.jpg',
        '.jpeg',
        '.png',
        '.gif',
        '.bmp',
        '.webp',
        '.tif',
        '.tiff'
      }.contains(p.extension(path).toLowerCase())) {
        return path;
      }
    }
  }
  if (reader.canProvide(Formats.htmlText)) {
    final html = await reader.readValue(Formats.htmlText);
    final src = RegExp(r'<img[^>]+src="([^"]+)"', caseSensitive: false)
        .firstMatch(html ?? '')
        ?.group(1);
    if (src != null && src.startsWith('file:///')) {
      final file = File.fromUri(Uri.parse(src));
      if (await file.exists()) return file.path;
    }
  }
  return null;
}

bool _insertText(TextEditingController controller, String? text) {
  if (text == null || text.isEmpty) return false;
  final value = controller.value;
  final range = value.selection.isValid
      ? value.selection
      : TextRange.collapsed(value.text.length);
  controller.value = TextEditingValue(
    text: value.text.replaceRange(range.start, range.end, text),
    selection: TextSelection.collapsed(offset: range.start + text.length),
  );
  return true;
}

Future<bool> pasteChatPlainText(
    BuildContext context, TextEditingController controller) async {
  final data = await Clipboard.getData(Clipboard.kTextPlain);
  return context.mounted && _insertText(controller, data?.text);
}

Future<bool> pasteChatClipboard(BuildContext context,
    TextEditingController controller, ValueChanged<String> onAttachment) async {
  final clipboard = SystemClipboard.instance;
  if (clipboard == null) return false;
  // Windows clipboard history can publish the selected item after the paste key event.
  const attempts = 10;
  for (var attempt = 0; attempt < attempts && context.mounted; attempt++) {
    String? path;
    String? text;
    try {
      final reader = await clipboard.read();
      try {
        path = await _readImagePath(reader);
      } catch (error) {
        debugPrint('Could not paste image: $error');
      }
      if (path == null && reader.canProvide(Formats.plainText)) {
        text = await reader.readValue(Formats.plainText);
      }
    } catch (error) {
      if (attempt == attempts - 1) {
        debugPrint('Could not read clipboard: $error');
      }
    }
    if (!context.mounted) return false;
    if (path != null) {
      onAttachment(path);
      return true;
    }
    if (_insertText(controller, text)) return true;
    if (attempt < attempts - 1) {
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
  }
  return false;
}
