import 'package:clinical_examination/core/content/content_enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'media_item.freezed.dart';

/// Shared visual learning asset attached to a step or clinical sign.
@freezed
abstract class MediaItem with _$MediaItem {
  const factory MediaItem({
    required String id,
    required MediaType type,
    required String title,
    required String caption,
    String? assetPath,
    String? remoteUrl,
    required bool isPlaceholder,
    @Default(<String>[]) List<String> guideSteps,
  }) = _MediaItem;
}
