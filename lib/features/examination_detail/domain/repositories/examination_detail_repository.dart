import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/examination_detail/domain/entities/examination_detail.dart';

abstract interface class ExaminationDetailRepository {
  Future<Result<ExaminationDetail>> getExaminationDetail(String examinationId);
}
