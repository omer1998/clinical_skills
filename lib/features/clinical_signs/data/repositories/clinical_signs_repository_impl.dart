import 'package:clinical_examination/core/errors/guard.dart';
import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/clinical_signs/data/datasources/clinical_signs_local_datasource.dart';
import 'package:clinical_examination/features/clinical_signs/domain/entities/clinical_sign.dart';
import 'package:clinical_examination/features/clinical_signs/domain/repositories/clinical_signs_repository.dart';

class ClinicalSignsRepositoryImpl implements ClinicalSignsRepository {
  const ClinicalSignsRepositoryImpl(this._datasource);

  final ClinicalSignsLocalDatasource _datasource;

  @override
  Future<Result<List<ClinicalSignSummary>>> getSigns({
    String searchQuery = '',
    String? systemId,
  }) =>
      guardLocal(
        () => _datasource.fetchSigns(
          searchQuery: searchQuery,
          systemId: systemId,
        ),
      );

  @override
  Future<Result<ClinicalSignDetail>> getSignDetail(String signId) =>
      guardLocal(() => _datasource.fetchSignDetail(signId));
}
