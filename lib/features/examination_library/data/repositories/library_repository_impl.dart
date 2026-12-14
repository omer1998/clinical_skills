import 'package:clinical_examination/core/errors/guard.dart';
import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/examination_library/data/datasources/library_local_datasource.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/clinical_system.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/examination_query.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/examination_summary.dart';
import 'package:clinical_examination/features/examination_library/domain/repositories/library_repository.dart';

class LibraryRepositoryImpl implements LibraryRepository {
  const LibraryRepositoryImpl(this._datasource);

  final LibraryLocalDatasource _datasource;

  @override
  Future<Result<List<ClinicalSystem>>> getClinicalSystems() =>
      guardLocal(_datasource.fetchClinicalSystems);

  @override
  Future<Result<ClinicalSystem>> getClinicalSystem(String systemId) =>
      guardLocal(() => _datasource.fetchClinicalSystem(systemId));

  @override
  Future<Result<List<ExaminationSummary>>> getSystemExaminations(
    String systemId,
  ) =>
      guardLocal(() => _datasource.fetchSystemExaminations(systemId));

  @override
  Future<Result<List<ExaminationSummary>>> searchExaminations(
    ExaminationQuery query,
  ) =>
      guardLocal(() => _datasource.searchExaminations(query));
}

