import 'package:clinical_examination/core/errors/guard.dart';
import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/progress/data/datasources/progress_local_datasource.dart';
import 'package:clinical_examination/features/progress/domain/entities/study_progress.dart';
import 'package:clinical_examination/features/progress/domain/repositories/progress_repository.dart';

class ProgressRepositoryImpl implements ProgressRepository {
  const ProgressRepositoryImpl(this._datasource);

  final ProgressLocalDatasource _datasource;

  @override
  Future<Result<void>> recordExaminationVisit(String examinationId) =>
      guardLocal(() => _datasource.recordExaminationVisit(examinationId));

  @override
  Future<Result<bool>> toggleStepCompletion({
    required String examinationId,
    required String stepId,
  }) =>
      guardLocal(
        () => _datasource.toggleStepCompletion(
          examinationId: examinationId,
          stepId: stepId,
        ),
      );

  @override
  Stream<Result<Set<String>>> watchCompletedStepIds(String examinationId) =>
      guardLocalStream(_datasource.watchCompletedStepIds(examinationId));

  @override
  Future<Result<OverallProgress>> getOverallProgress() =>
      guardLocal(_datasource.fetchOverallProgress);

  @override
  Stream<Result<OverallProgress>> watchOverallProgress() =>
      guardLocalStream(_datasource.watchOverallProgress());
}
