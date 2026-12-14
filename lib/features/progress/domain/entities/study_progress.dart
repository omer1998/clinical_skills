import 'package:freezed_annotation/freezed_annotation.dart';

part 'study_progress.freezed.dart';

/// Progress snapshot for one examination.
@freezed
abstract class ExaminationProgress with _$ExaminationProgress {
  const ExaminationProgress._();

  const factory ExaminationProgress({
    required String examinationId,
    required String examinationTitle,
    required String systemId,
    required String systemName,
    required int completedSteps,
    required int totalSteps,
    required DateTime lastOpenedAt,
  }) = _ExaminationProgress;

  double get completionFraction =>
      totalSteps == 0 ? 0 : completedSteps / totalSteps;

  bool get isCompleted => totalSteps > 0 && completedSteps >= totalSteps;
}

/// Aggregated study progress across all locally available examinations.
@freezed
abstract class OverallProgress with _$OverallProgress {
  const OverallProgress._();

  const factory OverallProgress({
    required int studiedExaminations,
    required int completedExaminations,
    required int totalDetailedExaminations,
    required int completedSteps,
    required int totalSteps,
    required List<ExaminationProgress> recentExaminations,
    required List<ExaminationProgress> dueForRevision,
  }) = _OverallProgress;

  double get stepCompletionFraction =>
      totalSteps == 0 ? 0 : completedSteps / totalSteps;
}
