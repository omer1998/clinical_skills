import 'package:clinical_examination/core/errors/guard.dart';
import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/examination_steps/data/datasources/step_local_datasource.dart';
import 'package:clinical_examination/features/examination_steps/domain/entities/examination_step.dart';
import 'package:clinical_examination/features/examination_steps/domain/repositories/step_repository.dart';

class StepRepositoryImpl implements StepRepository {
  const StepRepositoryImpl(this._datasource);

  final StepLocalDatasource _datasource;

  @override
  Future<Result<ExaminationStep>> getStep({
    required String examinationId,
    required String stepId,
  }) =>
      guardLocal(
        () => _datasource.fetchStep(
          examinationId: examinationId,
          stepId: stepId,
        ),
      );
}
