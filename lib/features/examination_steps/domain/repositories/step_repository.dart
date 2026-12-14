import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/examination_steps/domain/entities/examination_step.dart';

abstract interface class StepRepository {
  Future<Result<ExaminationStep>> getStep({
    required String examinationId,
    required String stepId,
  });
}
