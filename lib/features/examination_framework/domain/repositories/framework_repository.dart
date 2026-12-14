import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/examination_framework/domain/entities/examination_framework.dart';

abstract interface class FrameworkRepository {
  Future<Result<ExaminationFramework>> getFramework(String examinationId);
}
