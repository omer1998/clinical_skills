import 'package:cached_network_image/cached_network_image.dart';
import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/content/models/media_item.dart';
import 'package:flutter/material.dart';

/// Full-screen pinch-to-zoom image viewer with caption overlay.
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
              maxScale: 4.0,
              child: Center(child: _buildImage()),
            ),
          ),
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

  Widget _buildImage() {
    if (media.assetPath != null) {
      return Image.asset(media.assetPath!, fit: BoxFit.contain);
    }
    return CachedNetworkImage(
      imageUrl: media.remoteUrl!,
      fit: BoxFit.contain,
      placeholder: (context, url) =>
          const CircularProgressIndicator(color: Colors.white),
      errorWidget: (context, url, error) => const Icon(
        Icons.broken_image_outlined,
        color: Colors.white54,
        size: 48,
      ),
    );
  }
}
