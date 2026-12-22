import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart'
    show CircularProgressIndicator, Colors, Icons;

import '../media_provider.dart';

/// Displays zoomable images
class ImageInteractiveMedia extends StatelessWidget {
  final MediaProvider mediaProvider;
  const ImageInteractiveMedia({super.key, required this.mediaProvider});

  @override
  Widget build(BuildContext context) {
    final image = toImageProvider(mediaProvider);
    return _ZoomableImage(key: ValueKey(image), image: image);
  }

  static ImageProvider toImageProvider(MediaProvider provider) {
    if (provider is MemoryMediaProvider) {
      return MemoryImage(provider.data);
    } else if (provider is UrlMediaProvider) {
      return NetworkImage(provider.url);
    } else if (provider is AssetMediaProvider) {
      return AssetImage(provider.assetName);
    } else {
      throw StateError('Unsupported media provider $provider');
    }
  }
}

class _ZoomableImage extends StatefulWidget {
  const _ZoomableImage({super.key, required this.image});

  final ImageProvider image;

  @override
  State<_ZoomableImage> createState() => _ZoomableImageState();
}

class _ZoomableImageState extends State<_ZoomableImage> {
  final _controller = TransformationController();
  Offset _doubleTapPosition = Offset.zero;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleZoom() {
    if (_controller.value.getMaxScaleOnAxis() > 1.0) {
      _controller.value = Matrix4.identity();
      return;
    }

    // At 2x, translating by the tap position keeps that point in place
    // without moving the viewport outside the child bounds.
    _controller.value = Matrix4.identity()
      ..translateByDouble(-_doubleTapPosition.dx, -_doubleTapPosition.dy, 0, 1)
      ..scaleByDouble(2, 2, 2, 1);
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.black,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onDoubleTapDown: (details) =>
            _doubleTapPosition = details.localPosition,
        onDoubleTap: _toggleZoom,
        child: InteractiveViewer(
          transformationController: _controller,
          minScale: 1.0,
          maxScale: 4.0,
          child: SizedBox.expand(
            child: Image(
              image: widget.image,
              fit: BoxFit.contain,
              frameBuilder: (context, child, frame, wasSynchronouslyLoaded) =>
                  frame != null
                  ? child
                  : const Center(child: CircularProgressIndicator()),
              errorBuilder: (context, error, stackTrace) => const Center(
                child: Icon(Icons.broken_image, color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
