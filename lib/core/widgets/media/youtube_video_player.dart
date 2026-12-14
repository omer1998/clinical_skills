import 'package:cached_network_image/cached_network_image.dart';
import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/utils/youtube_utils.dart';
import 'package:clinical_examination/core/widgets/media/youtube_embed_frame.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Displays a lightweight YouTube thumbnail with Play button first, then loads
/// the inline YouTube embed on tap (plus an "Open on YouTube" fallback).
class YouTubeVideoPlayer extends StatefulWidget {
  const YouTubeVideoPlayer({
    super.key,
    required this.videoId,
    required this.title,
  });

  final String videoId;
  final String title;

  @override
  State<YouTubeVideoPlayer> createState() => _YouTubeVideoPlayerState();
}

class _YouTubeVideoPlayerState extends State<YouTubeVideoPlayer> {
  bool _isPlaying = false;

  @override
  Widget build(BuildContext context) {
    final watchUrl = youtubeWatchUrl(widget.videoId);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: AspectRatio(
            aspectRatio: 16 / 9,
            child: _isPlaying
                ? buildYouTubeEmbedFrame(widget.videoId)
                : _ThumbnailPreview(
                    videoId: widget.videoId,
                    onPlay: () => setState(() => _isPlaying = true),
                  ),
          ),
        ),
        if (kIsWeb)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => openExternalUrl(watchUrl),
              icon: const Icon(Icons.open_in_new, size: 15),
              label: const Text('Watch on YouTube'),
              style: TextButton.styleFrom(
                visualDensity: VisualDensity.compact,
                foregroundColor: context.colors.secondary,
              ),
            ),
          ),
      ],
    );
  }
}

class _ThumbnailPreview extends StatelessWidget {
  const _ThumbnailPreview({
    required this.videoId,
    required this.onPlay,
  });

  final String videoId;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPlay,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedNetworkImage(
            imageUrl: youtubeThumbnailUrl(videoId),
            fit: BoxFit.cover,
            placeholder: (context, url) => ColoredBox(
              color: context.colors.surfaceContainerLow,
              child: const Center(child: CircularProgressIndicator()),
            ),
            errorWidget: (context, url, error) => ColoredBox(
              color: context.colors.surfaceContainerLow,
              child: Icon(
                Icons.play_circle_outline,
                size: 48,
                color: context.colors.secondary,
              ),
            ),
          ),
          const ColoredBox(color: Colors.black26),
          Center(
            child: Container(
              width: 64,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFE62117),
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black38,
                    blurRadius: 10,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 32,
              ),
            ),
          ),
          Positioned(
            top: AppSpacing.sm,
            left: AppSpacing.sm,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Text(
                  'YouTube',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
