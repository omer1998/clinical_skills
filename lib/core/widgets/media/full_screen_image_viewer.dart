import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/content/models/media_item.dart';
import 'package:clinical_examination/core/widgets/media/clinical_illustration_image.dart';
import 'package:flutter/material.dart';

/// Full-screen pinch-to-zoom image viewer (supports both SVG and raster images)
/// with caption overlay.
class FullScreenImageViewer extends StatelessWidget {
  const FullScreenImageViewer({super.key, required this.media});

  final MediaItem media;

  static Future<void> open(BuildContext context, MediaItem media) {
    return Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => FullScreenImageViewer(media: media),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(media.title),
      ),
      body: Column(
        children: [
          Expanded(
            child: InteractiveViewer(
              minScale: 0.8,
              maxScale: 5.0,
              child: Center(
                child: ClinicalIllustrationImage(
                  media: media,
                  loadingColor: Colors.white,
                  errorWidget: const Icon(
                    Icons.broken_image_outlined,
                    color: Colors.white54,
                    size: 48,
                  ),
                ),
              ),
            ),
          ),
          if (media.caption.trim().isNotEmpty)
            SafeArea(
              top: false,
              child: Container(
                width: double.infinity,
                color: Colors.black87,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Text(
                  media.caption,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: Colors.white70),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
