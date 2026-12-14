import 'package:cached_network_image/cached_network_image.dart';
import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/content/content_enums.dart';
import 'package:clinical_examination/core/content/models/media_item.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/utils/youtube_utils.dart';
import 'package:clinical_examination/core/widgets/media/full_screen_image_viewer.dart';
import 'package:clinical_examination/core/widgets/media/inline_video_player.dart';
import 'package:clinical_examination/core/widgets/media/interactive_guide_card.dart';
import 'package:clinical_examination/core/widgets/media/youtube_video_player.dart';
import 'package:clinical_examination/core/widgets/media_placeholder.dart';
import 'package:flutter/material.dart';

/// Renders an illustration, video, or interactive guide with an editorial
/// header matching `LabeledContentBlock` and a clean framed visual below.
class MediaViewerCard extends StatelessWidget {
  const MediaViewerCard({super.key, required this.media});

  final MediaItem media;

  bool get _hasMediaSource =>
      media.assetPath != null || media.remoteUrl != null;

  @override
  Widget build(BuildContext context) {
    final hasTitle = media.title.trim().isNotEmpty;
    final hasCaption = media.caption.trim().isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (hasTitle) ...[
          _MediaHeader(media: media),
          const SizedBox(height: AppSpacing.sm),
        ],
        _buildVisual(context),
        if (hasCaption) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            media.caption,
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildVisual(BuildContext context) {
    if (media.type == MediaType.interactiveGuide &&
        media.guideSteps.isNotEmpty) {
      return InteractiveGuideCard(media: media);
    }

    if (media.isPlaceholder || !_hasMediaSource) {
      return MediaPlaceholder(type: media.type, title: media.title);
    }

    return switch (media.type) {
      MediaType.illustration => _IllustrationFrame(media: media),
      MediaType.video => _buildVideo(media),
      MediaType.interactiveGuide =>
        MediaPlaceholder(type: media.type, title: media.title),
    };
  }

  Widget _buildVideo(MediaItem media) {
    final ytId = extractYouTubeVideoId(media.remoteUrl);
    if (ytId != null) {
      return YouTubeVideoPlayer(videoId: ytId, title: media.title);
    }
    return InlineVideoPlayer(media: media);
  }
}

class _MediaHeader extends StatelessWidget {
  const _MediaHeader({required this.media});

  final MediaItem media;

  IconData get _icon => switch (media.type) {
        MediaType.illustration => Icons.image_outlined,
        MediaType.video => Icons.play_circle_outline,
        MediaType.interactiveGuide => Icons.auto_stories_outlined,
      };

  @override
  Widget build(BuildContext context) {
    final accent = context.colors.secondary;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: 3,
            decoration: BoxDecoration(
              color: accent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(_icon, size: 15, color: accent),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      media.type.label.toUpperCase(),
                      style: context.textTheme.labelSmall?.copyWith(
                        color: accent,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  media.title,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: context.colors.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IllustrationFrame extends StatelessWidget {
  const _IllustrationFrame({required this.media});

  final MediaItem media;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        onTap: () => FullScreenImageViewer.open(context, media),
        child: Stack(
          alignment: Alignment.bottomRight,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: context.colors.surfaceContainerLow,
                  border: Border.all(color: context.colors.outline),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: media.assetPath != null
                    ? Image.asset(
                        media.assetPath!,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            MediaPlaceholder(
                          type: media.type,
                          title: media.title,
                        ),
                      )
                    : CachedNetworkImage(
                        imageUrl: media.remoteUrl!,
                        fit: BoxFit.contain,
                        placeholder: (context, url) => const Center(
                          child: CircularProgressIndicator(),
                        ),
                        errorWidget: (context, url, error) => MediaPlaceholder(
                          type: media.type,
                          title: media.title,
                        ),
                      ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.zoom_out_map, size: 14, color: Colors.white),
                      SizedBox(width: 4),
                      Text(
                        'Zoom',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
