import 'dart:io';

import 'package:enough_media/enough_media.dart';
import 'package:path_provider/path_provider.dart' as pp;

class FileHelper {
  FileHelper._();

  static Future<File> saveAsFile(MemoryMediaProvider provider) async {
    final directory = await pp.getTemporaryDirectory();
    // Attachment names may include untrusted path components.
    var name = provider.name.split(RegExp(r'[/\\]')).last;
    if (name.isEmpty || name == '.' || name == '..') {
      name = 'attachment';
    }
    final file = File('${directory.path}/$name');
    await file.writeAsBytes(provider.data, flush: true);
    return file;
  }
}
