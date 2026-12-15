import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

/// Selected browser file payload.
class PickedFile {
  const PickedFile({required this.name, required this.bytes});

  final String name;
  final Uint8List bytes;

  bool get isVideo => name.toLowerCase().endsWith('.mp4');
}

/// Encapsulates browser-specific file, clipboard, drag-and-drop, and scroll
/// APIs so UI components stay free of `dart:js_interop` and `package:web`.
abstract final class BrowserFileService {
  static Future<PickedFile?> pickMediaFile() async {
    final input = web.HTMLInputElement()
      ..type = 'file'
      ..accept = 'image/*,.svg,video/mp4';
    input.click();
    await input.onChange.first;

    final file = input.files?.item(0);
    if (file == null) return null;
    return _readWebFile(file);
  }

  /// Extracts the first dropped image or MP4 video from a DOM `drop` event.
  static Future<PickedFile?> extractDroppedFile(web.Event event) async {
    event.preventDefault();
    final dragEvent = event as web.DragEvent;
    final file = dragEvent.dataTransfer?.files.item(0);
    if (file == null) return null;
    if (!_isSupportedMedia(file)) return null;
    return _readWebFile(file);
  }

  /// Extracts an image from a DOM `paste` event (including screenshots).
  static Future<PickedFile?> extractPastedImage(web.Event event) async {
    final clipEvent = event as web.ClipboardEvent;
    final items = clipEvent.clipboardData?.items;
    if (items == null) return null;

    for (var i = 0; i < items.length; i++) {
      final item = items[i];
      if (!item.type.startsWith('image/')) continue;
      final file = item.getAsFile();
      if (file == null) continue;
      event.preventDefault();

      final ext = _extensionFromMime(item.type);
      final name = file.name.isNotEmpty
          ? file.name
          : 'pasted_${DateTime.now().millisecondsSinceEpoch}.$ext';
      return _readWebFile(file, overrideName: name);
    }
    return null;
  }

  static void copyText(String text) {
    web.window.navigator.clipboard.writeText(text);
  }

  static void scrollToTop() {
    web.window.scrollTo(0.toJS, 0);
  }

  static void downloadJson({
    required String fileName,
    required String jsonText,
  }) {
    final blob = web.Blob(
      [jsonText.toJS].toJS,
      web.BlobPropertyBag(type: 'application/json'),
    );
    final url = web.URL.createObjectURL(blob);
    final anchor = web.HTMLAnchorElement()
      ..href = url
      ..download = fileName;
    anchor.click();
    web.URL.revokeObjectURL(url);
  }

  /// Creates an in-memory `image/svg+xml` Blob URL so `<img>` renders SVGs
  /// reliably even when Storage serves them as `text/plain` or `attachment`.
  static String createSvgBlobUrl(String svgMarkup) {
    var normalized = svgMarkup.trim();
    if (normalized.contains('<svg') && !normalized.contains('xmlns=')) {
      normalized = normalized.replaceFirst(
        '<svg',
        '<svg xmlns="http://www.w3.org/2000/svg"',
      );
    }
    final blob = web.Blob(
      [normalized.toJS].toJS,
      web.BlobPropertyBag(type: 'image/svg+xml;charset=utf-8'),
    );
    return web.URL.createObjectURL(blob);
  }

  static void revokeObjectUrl(String url) {
    web.URL.revokeObjectURL(url);
  }

  static bool _isSupportedMedia(web.File file) {
    final type = file.type.toLowerCase();
    final name = file.name.toLowerCase();
    return type.startsWith('image/') ||
        type == 'video/mp4' ||
        name.endsWith('.svg') ||
        name.endsWith('.mp4') ||
        name.endsWith('.png') ||
        name.endsWith('.jpg') ||
        name.endsWith('.jpeg') ||
        name.endsWith('.webp');
  }

  static String _extensionFromMime(String mime) {
    if (mime.contains('jpeg') || mime.contains('jpg')) return 'jpg';
    if (mime.contains('webp')) return 'webp';
    return 'png';
  }

  static Future<PickedFile> _readWebFile(
    web.File file, {
    String? overrideName,
  }) async {
    final buffer = await file.arrayBuffer().toDart;
    return PickedFile(
      name: overrideName ?? file.name,
      bytes: Uint8List.view(buffer.toDart),
    );
  }
}
