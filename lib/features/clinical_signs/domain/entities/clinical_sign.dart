import 'package:clinical_examination/core/content/content_enums.dart';
import 'package:clinical_examination/core/content/models/media_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'clinical_sign.freezed.dart';

@freezed
abstract class ClinicalSignSummary with _$ClinicalSignSummary {
  const factory ClinicalSignSummary({
    required String id,
    required String systemId,
    required String systemName,
    required String name,
    required String definition,
    required ReviewStatus reviewStatus,
  }) = _ClinicalSignSummary;
}

@freezed
abstract class LinkedExaminationRef with _$LinkedExaminationRef {
  const factory LinkedExaminationRef({
    required String id,
    required String title,
    required String systemName,
  }) = _LinkedExaminationRef;
}

@freezed
abstract class ClinicalSignDetail with _$ClinicalSignDetail {
  const factory ClinicalSignDetail({
    required String id,
    required String systemId,
    required String systemName,
    required String name,
    required String definition,
    required String howToIdentify,
    required String examinationTechnique,
    String? normalVsAbnormal,
    required String clinicalSignificance,
    required List<String> commonAssociations,
    required List<LinkedExaminationRef> linkedExaminations,
    required List<MediaItem> media,
    required ReviewStatus reviewStatus,
  }) = _ClinicalSignDetail;
}
