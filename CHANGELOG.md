## [3.1.1] - 2026-12-27
* Prevent path traversal when saving audio and video attachments to temporary files. Thanks to [Saiyam Verma (@Vermasaiyam)](https://github.com/Vermasaiyam) for the report.

## [3.1.0] - 2026-12-22
* Replace `photo_view` with Flutter's built-in `InteractiveViewer` for image zoom and pan.
* Upgrade dependencies

## [3.0.0] - 2025-06-23
* Ensure compatibility with Flutter 3.32
* Switch to `pdfrx` package for PDF support

## [2.3.1] - 2024-05-22
* Ensure compatibility with Flutter 3.22

## [2.3.0] - 2024-05-22
* Update dependencies

## [2.2.2] - 2023-11-20
* Fix hero animation problem when useHeroAnimation is set to false
* Update dependencies
* Improve code style

## [2.2.1] - 2023-10-05
* Update dependencies

## [2.2.0] - 2022-05-18
* Use pdfx instead of package:native_pdf_view package
* Ensure compatibility with Flutter 3.0

## [2.1.0] - 2021-07-21
* Use builder function instead of prebuild fallback widgets
* `MediaProviders` can now be converted for easier consumption

## [2.0.0] - 2021-06-13
* Restructured package
* Use `chewie_audio` instead of `flutter_sound_lite` package for better iOS support
* Use `CupertinoContextMenu` on iOS and MacOS when there are context menu items registered on a `PreviewMediaWidget`
* Use `fallbackBuilder` instead of `fallbackWidget` for better performance in the `PreviewMediaWidget` and `InteractiveMediaWidget`
* Removed `WidgetRegistry` as the fallback builders are a better way to control fallback generation

## [1.0.0] - 2021-03-10
* Support null-safefty
* Use open source [native_pdf_view](https://pub.dev/packages/native_pdf_view) package instead of commercial package
* Improved video controls

## [0.2.0] - 2021-02-02
* A `MediaProvider` can now also have a description that can be useful when sharing the media to other apps.
* The hero animation now works also for text media.
* Specify context menu items for `MediaPreviewWidget`s by specifying the `contextMenuEntries` and `onContextMenuSelected` parameters.

## [0.1.0] - 2021-01-19

* Opinionated but extensible collection of preview and interactive media widgets.
* Supports image, audio, PDF and text media for interactive experiences.
* Supports image and text for preview experiences.
