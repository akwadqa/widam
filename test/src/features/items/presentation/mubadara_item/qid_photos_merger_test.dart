import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:widam/src/features/items/presentation/mubadara_item/utils/qid_photos_merger.dart';

const _red = ui.Color(0xFFFF0000);
const _blue = ui.Color(0xFF0000FF);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('puts the front above the back in one image, then deletes it',
      (tester) async {
    await tester.runAsync(() async {
      final directory = await Directory.systemTemp.createTemp('merger_test');
      addTearDown(() => directory.delete(recursive: true));
      final front = await _photo(directory, 'front.png', _red, 300, 200);
      final back = await _photo(directory, 'back.png', _blue, 600, 300);

      final merged = await mergeQidPhotos(front: front, back: back);

      final codec = await ui.instantiateImageCodec(await merged.readAsBytes());
      final image = (await codec.getNextFrame()).image;
      expect((image.width, image.height), (1200, 800 + 24 + 600));
      final pixels = (await image.toByteData())!;
      List<int> rgbAt(int y) => pixels.buffer
          .asUint8List((y * image.width + image.width ~/ 2) * 4, 3)
          .toList();
      expect(rgbAt(400), [255, 0, 0]);
      expect(rgbAt(1100), [0, 0, 255]);

      await deleteMergedQidPhoto(merged);
      expect(File(merged.path).existsSync(), isFalse);
    });
  });
}

Future<XFile> _photo(Directory directory, String name, ui.Color color,
    int width, int height) async {
  final recorder = ui.PictureRecorder();
  ui.Canvas(recorder).drawColor(color, ui.BlendMode.src);
  final image = await recorder.endRecording().toImage(width, height);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  final file = File('${directory.path}/$name');
  await file.writeAsBytes(bytes!.buffer.asUint8List());
  return XFile(file.path);
}
