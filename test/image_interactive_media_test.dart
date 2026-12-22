import 'dart:convert';

import 'package:enough_media/enough_media.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show MaterialApp;

void main() {
  testWidgets('image starts fitted and supports double-tap, pan, and pinch', (
    tester,
  ) async {
    final provider = MemoryMediaProvider(
      'test.png',
      'image/png',
      base64Decode(
        'iVBORw0KGgoAAAANSUhEUgAAAAIAAAABCAIAAAB7QOjdAAAAC0lEQVR4nGP4DwYAFPIF'
        '+6QNfF4AAAAASUVORK5CYII=',
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: SizedBox(
            width: 300,
            height: 300,
            child: InteractiveMediaWidget(mediaProvider: provider),
          ),
        ),
      ),
    );
    final viewer = find.byType(InteractiveViewer);
    await tester.runAsync(() {
      return precacheImage(
        ImageInteractiveMedia.toImageProvider(provider),
        tester.element(viewer),
      );
    });
    await tester.pumpAndSettle();

    final image = tester.widget<Image>(find.byType(Image));
    expect(image.fit, BoxFit.contain);
    expect(image.alignment, Alignment.center);
    expect(tester.widget<RawImage>(find.byType(RawImage)).image, isNotNull);
    final controller = tester
        .widget<InteractiveViewer>(viewer)
        .transformationController!;
    expect(controller.value.isIdentity(), isTrue);

    Future<void> doubleTap(Offset position) async {
      await tester.tapAt(position);
      await tester.pump(const Duration(milliseconds: 50));
      await tester.tapAt(position);
      await tester.pumpAndSettle();
    }

    final position = tester.getCenter(viewer) + const Offset(45, -30);
    await doubleTap(position);
    expect(controller.value.getMaxScaleOnAxis(), 2.0);
    final translation = controller.value.getTranslation();

    await tester.drag(viewer, const Offset(-60, 0));
    await tester.pumpAndSettle();
    expect(controller.value.getTranslation().x, lessThan(translation.x));

    await doubleTap(position);
    expect(controller.value.isIdentity(), isTrue);

    final center = tester.getCenter(viewer);
    final left = await tester.startGesture(center - const Offset(20, 0));
    final right = await tester.startGesture(center + const Offset(20, 0));
    await left.moveBy(const Offset(-30, 0));
    await right.moveBy(const Offset(30, 0));
    await left.up();
    await right.up();
    await tester.pumpAndSettle();
    expect(controller.value.getMaxScaleOnAxis(), greaterThan(1.0));
  });
}
