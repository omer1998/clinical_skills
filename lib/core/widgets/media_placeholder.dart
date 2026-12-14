import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/content/content_enums.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

/// Neutral frame shown where approved original media is not yet available.
///
/// Real illustration/video rendering (zoom, full screen, playback) is added in
/// the visual-learning stage; the placeholder keeps layouts realistic now.
class MediaPlaceholder extends StatelessWidget {
  const MediaPlaceholder({
    super.key,
    required this.type,
    required this.title,
  });

  final MediaType type;
  final String title;

  IconData get _icon => switch (type) {
        MediaType.illustration => Icons.image_outlined,
        MediaType.video => Icons.play_circle_outline,
        MediaType.interactiveGuide => Icons.touch_app_outlined,
      };

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: context.colors.outline),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(_icon, size: 40, color: context.colors.onSurfaceVariant),
              const SizedBox(height: AppSpacing.sm),
              Text(
                title,
                style: context.textTheme.titleSmall,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Placeholder ${type.label.toLowerCase()} · original media pending',
                style: context.textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
