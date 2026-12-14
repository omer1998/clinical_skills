import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/clinical_signs/domain/entities/clinical_sign.dart';

abstract interface class ClinicalSignsRepository {
  Future<Result<List<ClinicalSignSummary>>> getSigns({
    String searchQuery = '',
    String? systemId,
  });

  Future<Result<ClinicalSignDetail>> getSignDetail(String signId);
}
