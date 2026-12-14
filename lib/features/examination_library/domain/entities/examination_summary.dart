import 'package:clinical_examination/core/content/content_enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'examination_summary.freezed.dart';

/// Lightweight description of an examination used in lists and search.
@freezed
abstract class ExaminationSummary with _$ExaminationSummary {
  const ExaminationSummary._();

  const factory ExaminationSummary({
    required String id,
    required String systemId,
    required String systemName,
    required String title,
    required String description,
    required Difficulty difficulty,
    required int estimatedMinutes,
    required bool isFocused,
    required ReviewStatus reviewStatus,
    required int stepCount,
  }) = _ExaminationSummary;

  /// Whether the detailed framework and steps have been authored yet.
  bool get hasDetailedContent => stepCount > 0;
}
