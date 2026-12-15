import 'package:cached_network_image/cached_network_image.dart';
import 'package:clinical_examination/core/content/models/media_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Renders either an SVG (`flutter_svg`) or raster (`CachedNetworkImage` /
/// `Image.asset`) clinical illustration cleanly with loading & error fallbacks.
class ClinicalIllustrationImage extends StatelessWidget {
  const ClinicalIllustrationImage({
    super.key,
    required this.media,
    required this.errorWidget,
    this.loadingColor,
  });

  final MediaItem media;
  final Widget errorWidget;
  final Color? loadingColor;

  static bool isSvgSource(String? pathOrUrl) {
    if (pathOrUrl == null || pathOrUrl.isEmpty) return false;
    final uri = Uri.tryParse(pathOrUrl);
    final path = (uri?.path ?? pathOrUrl).toLowerCase();
    return path.endsWith('.svg');
  }

  @override
  Widget build(BuildContext context) {
    final assetPath = media.assetPath;
    if (assetPath != null) {
      if (isSvgSource(assetPath)) {
        return SvgPicture.asset(
          assetPath,
          fit: BoxFit.contain,
          placeholderBuilder: (_) => _buildLoader(),
        );
      }
      return Image.asset(
        assetPath,
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => errorWidget,
      );
    }

    final remoteUrl = media.remoteUrl;
    if (remoteUrl == null || remoteUrl.isEmpty) return errorWidget;

    if (isSvgSource(remoteUrl)) {
      return SvgPicture.network(
        remoteUrl,
        fit: BoxFit.contain,
        placeholderBuilder: (_) => _buildLoader(),
        errorBuilder: (_, _, _) => errorWidget,
      );
    }

    return CachedNetworkImage(
      imageUrl: remoteUrl,
      fit: BoxFit.contain,
      placeholder: (_, _) => _buildLoader(),
      errorWidget: (_, _, _) => errorWidget,
    );
  }

  Widget _buildLoader() {
    return Center(
      child: CircularProgressIndicator(color: loadingColor),
    );
  }
}
