import 'package:clinical_examination/core/content/content_enums.dart';
import 'package:clinical_examination/core/content/models/step_abnormality.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'content_bundle_dto.freezed.dart';
part 'content_bundle_dto.g.dart';

// Slim wire format for per-system educational content bundles.
// A single `version` at the top of each bundle controls updates.

@freezed
abstract class ContentBundleDto with _$ContentBundleDto {
  const factory ContentBundleDto({
    required String id,
    required int version,
    DateTime? updatedAt,
    @Default(<ClinicalSystemDto>[]) List<ClinicalSystemDto> systems,
    @Default(<ExaminationDto>[]) List<ExaminationDto> examinations,
    @Default(<ClinicalSignDto>[]) List<ClinicalSignDto> clinicalSigns,
  }) = _ContentBundleDto;

  factory ContentBundleDto.fromJson(Map<String, dynamic> json) =>
      _$ContentBundleDtoFromJson(json);
}

@freezed
abstract class ClinicalSystemDto with _$ClinicalSystemDto {
  const factory ClinicalSystemDto({
    required String id,
    required String name,
    required String summary,
    required String iconKey,
    required int sortOrder,
  }) = _ClinicalSystemDto;

  factory ClinicalSystemDto.fromJson(Map<String, dynamic> json) =>
      _$ClinicalSystemDtoFromJson(json);
}

@freezed
abstract class ExaminationDto with _$ExaminationDto {
  const factory ExaminationDto({
    required String id,
    required String systemId,
    required String title,
    required String description,
    required String clinicalPurpose,
    required int estimatedMinutes,
    required Difficulty difficulty,
    @Default(false) bool isFocused,
    required int sortOrder,
    @Default(ReviewStatus.pendingClinicalReview) ReviewStatus reviewStatus,
    @Default(<String>[]) List<String> equipment,
    @Default(<LearningObjectiveDto>[]) List<LearningObjectiveDto> objectives,
    @Default(<ExaminationSectionDto>[]) List<ExaminationSectionDto> sections,
    @Default(<InterpretationFindingDto>[])
    List<InterpretationFindingDto> interpretation,
    @Default(<String>[]) List<String> completionSteps,
  }) = _ExaminationDto;

  factory ExaminationDto.fromJson(Map<String, dynamic> json) =>
      _$ExaminationDtoFromJson(json);
}

@freezed
abstract class LearningObjectiveDto with _$LearningObjectiveDto {
  const factory LearningObjectiveDto({
    required String id,
    required String text,
  }) = _LearningObjectiveDto;

  factory LearningObjectiveDto.fromJson(Map<String, dynamic> json) =>
      _$LearningObjectiveDtoFromJson(json);
}

@freezed
abstract class ExaminationSectionDto with _$ExaminationSectionDto {
  const factory ExaminationSectionDto({
    required String id,
    required String title,
    required String summary,
    String? patientPositioning,
    String? examinerPositioning,
    @Default(<ExaminationSectionDto>[]) List<ExaminationSectionDto> subsections,
    @Default(<ExaminationStepDto>[]) List<ExaminationStepDto> steps,
  }) = _ExaminationSectionDto;

  factory ExaminationSectionDto.fromJson(Map<String, dynamic> json) =>
      _$ExaminationSectionDtoFromJson(json);
}

@freezed
abstract class ExaminationStepDto with _$ExaminationStepDto {
  const factory ExaminationStepDto({
    required String id,
    required String title,
    required String cue,
    required String technique,
    @Default(<String>[]) List<String> techniqueSteps,
    String? patientPositioning,
    String? examinerPositioning,
    String? rationale,
    String? normal,
    @StepAbnormalityJsonConverter()
    @Default(<StepAbnormality>[])
    List<StepAbnormality> abnormal,
    @Default(<String>[]) List<String> mistakes,
    @Default(<MediaAssetDto>[]) List<MediaAssetDto> media,
  }) = _ExaminationStepDto;

  factory ExaminationStepDto.fromJson(Map<String, dynamic> json) =>
      _$ExaminationStepDtoFromJson(json);
}

@freezed
abstract class ClinicalSignDto with _$ClinicalSignDto {
  const factory ClinicalSignDto({
    required String id,
    required String systemId,
    required String name,
    required String definition,
    required String howToIdentify,
    required String examinationTechnique,
    String? normalVsAbnormal,
    required String clinicalSignificance,
    @Default(<String>[]) List<String> commonAssociations,
    @Default(<String>[]) List<String> linkedExaminationIds,
    @Default(<MediaAssetDto>[]) List<MediaAssetDto> media,
    @Default(ReviewStatus.pendingClinicalReview) ReviewStatus reviewStatus,
    @Default(0) int sortOrder,
  }) = _ClinicalSignDto;

  factory ClinicalSignDto.fromJson(Map<String, dynamic> json) =>
      _$ClinicalSignDtoFromJson(json);
}

@freezed
abstract class MediaAssetDto with _$MediaAssetDto {
  const factory MediaAssetDto({
    required String id,
    required MediaType type,
    required String title,
    required String caption,
    String? assetPath,
    String? remoteUrl,
    @Default(true) bool isPlaceholder,
    @Default(<String>[]) List<String> guideSteps,
  }) = _MediaAssetDto;

  factory MediaAssetDto.fromJson(Map<String, dynamic> json) =>
      _$MediaAssetDtoFromJson(json);
}

@freezed
abstract class InterpretationFindingDto with _$InterpretationFindingDto {
  const factory InterpretationFindingDto({
    required String id,
    required String finding,
    required FindingCategory category,
    required String significance,
    String? linkedSignId,
  }) = _InterpretationFindingDto;

  factory InterpretationFindingDto.fromJson(Map<String, dynamic> json) =>
      _$InterpretationFindingDtoFromJson(json);
}
