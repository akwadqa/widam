import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:image_picker/image_picker.dart';

const int _mergedWidth = 1200;
const double _gap = 24;
const String _mergedFileName = 'qid_front_back.png';

/// Puts the front of the ID card above the back in one image.
Future<XFile> mergeQidPhotos(
    {required XFile front, required XFile back}) async {
  final frontImage = await _decode(front);
  final backImage = await _decode(back);
  final height = frontImage.height + _gap + backImage.height;

  final recorder = ui.PictureRecorder();
  ui.Canvas(recorder)
    ..drawColor(const ui.Color(0xFFFFFFFF), ui.BlendMode.src)
    ..drawImage(frontImage, ui.Offset.zero, ui.Paint())
    ..drawImage(
        backImage, ui.Offset(0, frontImage.height + _gap), ui.Paint());
  final picture = recorder.endRecording();
  final merged = await picture.toImage(
      max(frontImage.width, backImage.width), height.ceil());
  final bytes = await merged.toByteData(format: ui.ImageByteFormat.png);

  for (final image in [frontImage, backImage, merged]) {
    image.dispose();
  }
  picture.dispose();
  if (bytes == null) throw StateError('Could not encode the ID photos');

  final directory = await Directory.systemTemp.createTemp('qid');
  final file = File('${directory.path}/$_mergedFileName');
  await file.writeAsBytes(bytes.buffer.asUint8List());
  return XFile(file.path, name: _mergedFileName);
}

Future<void> deleteMergedQidPhoto(XFile photo) =>
    File(photo.path).parent.delete(recursive: true);

Future<ui.Image> _decode(XFile photo) async {
  final codec = await ui.instantiateImageCodec(await photo.readAsBytes(),
      targetWidth: _mergedWidth);
  final frame = await codec.getNextFrame();
  codec.dispose();
  return frame.image;
}
