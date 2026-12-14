import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/content/models/media_item.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/widgets/media_placeholder.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

/// Embedded demonstration video player with play/pause and progress scrubber.
class InlineVideoPlayer extends StatefulWidget {
  const InlineVideoPlayer({super.key, required this.media});

  final MediaItem media;

  @override
  State<InlineVideoPlayer> createState() => _InlineVideoPlayerState();
}

class _InlineVideoPlayerState extends State<InlineVideoPlayer> {
  VideoPlayerController? _controller;
  bool _hasError = false;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initController();
  }

  Future<void> _initController() async {
    try {
      final media = widget.media;
      final controller = media.assetPath != null
          ? VideoPlayerController.asset(media.assetPath!)
          : VideoPlayerController.networkUrl(Uri.parse(media.remoteUrl!));

      _controller = controller;
      await controller.initialize();
      if (!mounted) return;
      controller.addListener(_onTick);
      setState(() => _isInitialized = true);
    } catch (_) {
      if (mounted) setState(() => _hasError = true);
    }
  }

  void _onTick() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller?.removeListener(_onTick);
    _controller?.dispose();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return MediaPlaceholder(type: widget.media.type, title: widget.media.title);
    }
    final controller = _controller;
    if (!_isInitialized || controller == null) {
      return AspectRatio(
        aspectRatio: 16 / 9,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: context.colors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: const Center(child: CircularProgressIndicator()),
        ),
      );
    }

    final value = controller.value;
    final position = value.position;
    final duration = value.duration;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: value.aspectRatio > 0 ? value.aspectRatio : 16 / 9,
            child: Stack(
              alignment: Alignment.center,
              children: [
                VideoPlayer(controller),
                IconButton.filled(
                  onPressed: () {
                    value.isPlaying ? controller.pause() : controller.play();
                  },
                  icon: Icon(
                    value.isPlaying ? Icons.pause : Icons.play_arrow,
                  ),
                ),
              ],
            ),
          ),
          Container(
            color: context.colors.surfaceContainerLow,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            child: Column(
              children: [
                VideoProgressIndicator(
                  controller,
                  allowScrubbing: true,
                  colors: VideoProgressColors(
                    playedColor: context.colors.secondary,
                    bufferedColor:
                        context.colors.secondary.withValues(alpha: 0.25),
                    backgroundColor: context.colors.outline,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _formatDuration(position),
                      style: context.textTheme.labelSmall,
                    ),
                    Text(
                      _formatDuration(duration),
                      style: context.textTheme.labelSmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
