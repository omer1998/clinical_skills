import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/progress/domain/entities/study_progress.dart';

abstract interface class ProgressRepository {
  Future<Result<void>> recordExaminationVisit(String examinationId);

  Future<Result<bool>> toggleStepCompletion({
    required String examinationId,
    required String stepId,
  });

  Stream<Result<Set<String>>> watchCompletedStepIds(String examinationId);

  Future<Result<OverallProgress>> getOverallProgress();

  /// Emits an updated [OverallProgress] whenever visits or step completions
  /// change in local storage.
  Stream<Result<OverallProgress>> watchOverallProgress();
}
