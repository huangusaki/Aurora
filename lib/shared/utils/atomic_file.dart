import 'dart:io';

import 'package:uuid/uuid.dart';

Future<void> writeAtomicText(File file, String text) async {
  await file.parent.create(recursive: true);
  final staged = File('${file.path}.${const Uuid().v4()}.tmp');
  try {
    await staged.writeAsString(text, flush: true);
    await staged.rename(file.path);
  } on FileSystemException {
    if (await staged.exists()) await staged.delete();
    rethrow;
  }
}
