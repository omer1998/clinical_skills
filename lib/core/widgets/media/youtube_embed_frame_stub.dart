import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/utils/youtube_utils.dart';
import 'package:flutter/material.dart';

/// Fallback non-web YouTube embed frame (also used in VM widget tests).
Widget buildYouTubeEmbedFrame(String videoId) {
  return ColoredBox(
    color: Colors.black87,
    child: Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Builder(
          builder: (context) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.ondemand_video, color: Colors.white, size: 36),
              const SizedBox(height: AppSpacing.sm),
              Text(
                youtubeWatchUrl(videoId),
                style: context.textTheme.bodySmall?.copyWith(
                  color: Colors.white70,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

void openExternalUrl(String url) {
  // Handled on web via `window.open`; mobile builds can wire `url_launcher`.
}
