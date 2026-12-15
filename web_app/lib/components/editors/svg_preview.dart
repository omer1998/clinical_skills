import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../services/browser_file_service.dart';

/// Renders a remote `.svg` URL reliably inside `<img>` by fetching the SVG XML
/// and wrapping it in an `image/svg+xml` Blob URL. This bypasses Supabase
/// Storage's `text/plain` / `Content-Disposition: attachment` headers on SVGs.
class SvgPreview extends StatefulComponent {
  const SvgPreview({
    super.key,
    required this.url,
    required this.alt,
  });

  final String url;
  final String alt;

  @override
  State<SvgPreview> createState() => _SvgPreviewState();
}

class _SvgPreviewState extends State<SvgPreview> {
  String? _blobUrl;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _loadSvg(component.url);
  }

  @override
  void didUpdateComponent(covariant SvgPreview oldComponent) {
    super.didUpdateComponent(oldComponent);
    if (oldComponent.url != component.url) {
      _revokeCurrent();
      _loadSvg(component.url);
    }
  }

  @override
  void dispose() {
    _revokeCurrent();
    super.dispose();
  }

  void _revokeCurrent() {
    final current = _blobUrl;
    if (current != null) {
      BrowserFileService.revokeObjectUrl(current);
      _blobUrl = null;
    }
  }

  Future<void> _loadSvg(String url) async {
    setState(() => _failed = false);
    try {
      final response = await http.get(Uri.parse(url));
      if (!mounted) return;
      if (response.statusCode != 200) {
        setState(() => _failed = true);
        return;
      }
      final svgText = utf8.decode(response.bodyBytes);
      final blobUrl = BrowserFileService.createSvgBlobUrl(svgText);
      setState(() => _blobUrl = blobUrl);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  Component build(BuildContext context) {
    final blobUrl = _blobUrl;
    if (blobUrl != null) {
      return img(classes: 'media-thumb', src: blobUrl, alt: component.alt);
    }
    if (_failed) {
      return div(classes: 'media-placeholder', [
        .text('Could not preview SVG (${component.url})'),
      ]);
    }
    return div(classes: 'media-placeholder', [.text('Loading SVG preview...')]);
  }
}
