import 'dart:io';
import 'dart:typed_data';

import 'package:enough_media/enough_media.dart';
import 'package:enough_media/src/util/file_helper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

void main() {
  late Directory directory;

  setUp(() async {
    final original = PathProviderPlatform.instance;
    directory = await Directory.systemTemp.createTemp('enough_media_test_');
    PathProviderPlatform.instance = _TestPathProvider(directory.path);
    addTearDown(() async {
      PathProviderPlatform.instance = original;
      await directory.delete(recursive: true);
    });
    await Directory('${directory.path}/folder').create();
  });

  for (final (name, expectedName) in [
    ('clip.mp4', 'clip.mp4'),
    ('folder/clip.mp4', 'clip.mp4'),
    (r'folder\clip.mp4', 'clip.mp4'),
    ('', 'attachment'),
    ('folder/', 'attachment'),
    ('.', 'attachment'),
    ('..', 'attachment'),
  ]) {
    test('saveAsFile uses "$expectedName" for "$name"', () async {
      final data = Uint8List.fromList([1, 2, 3]);
      final file = await FileHelper.saveAsFile(
        MemoryMediaProvider(name, 'video/mp4', data),
      );

      expect(file.path, '${directory.path}/$expectedName');
      expect(await file.readAsBytes(), data);
    });
  }
}

class _TestPathProvider extends PathProviderPlatform {
  _TestPathProvider(this.path);

  final String path;

  @override
  Future<String?> getTemporaryPath() async => path;
}
