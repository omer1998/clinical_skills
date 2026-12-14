import 'package:clinical_examination/core/errors/guard.dart';
import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/examination_detail/data/datasources/examination_detail_local_datasource.dart';
import 'package:clinical_examination/features/examination_detail/domain/entities/examination_detail.dart';
import 'package:clinical_examination/features/examination_detail/domain/repositories/examination_detail_repository.dart';

class ExaminationDetailRepositoryImpl implements ExaminationDetailRepository {
  const ExaminationDetailRepositoryImpl(this._datasource);

  final ExaminationDetailLocalDatasource _datasource;

  @override
  Future<Result<ExaminationDetail>> getExaminationDetail(
    String examinationId,
  ) =>
      guardLocal(() => _datasource.fetchExaminationDetail(examinationId));
}
