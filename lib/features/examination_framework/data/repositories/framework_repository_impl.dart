import 'package:clinical_examination/core/errors/guard.dart';
import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/examination_framework/data/datasources/framework_local_datasource.dart';
import 'package:clinical_examination/features/examination_framework/domain/entities/examination_framework.dart';
import 'package:clinical_examination/features/examination_framework/domain/repositories/framework_repository.dart';

class FrameworkRepositoryImpl implements FrameworkRepository {
  const FrameworkRepositoryImpl(this._datasource);

  final FrameworkLocalDatasource _datasource;

  @override
  Future<Result<ExaminationFramework>> getFramework(String examinationId) =>
      guardLocal(() => _datasource.fetchFramework(examinationId));
}
