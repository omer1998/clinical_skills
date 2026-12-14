// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_bundle_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ContentBundleDto _$ContentBundleDtoFromJson(Map<String, dynamic> json) =>
    _ContentBundleDto(
      id: json['id'] as String,
      version: (json['version'] as num).toInt(),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      systems:
          (json['systems'] as List<dynamic>?)
              ?.map(
                (e) => ClinicalSystemDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <ClinicalSystemDto>[],
      examinations:
          (json['examinations'] as List<dynamic>?)
              ?.map((e) => ExaminationDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ExaminationDto>[],
      clinicalSigns:
          (json['clinicalSigns'] as List<dynamic>?)
              ?.map((e) => ClinicalSignDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ClinicalSignDto>[],
    );

Map<String, dynamic> _$ContentBundleDtoToJson(_ContentBundleDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'version': instance.version,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'systems': instance.systems.map((e) => e.toJson()).toList(),
      'examinations': instance.examinations.map((e) => e.toJson()).toList(),
      'clinicalSigns': instance.clinicalSigns.map((e) => e.toJson()).toList(),
    };

_ClinicalSystemDto _$ClinicalSystemDtoFromJson(Map<String, dynamic> json) =>
    _ClinicalSystemDto(
      id: json['id'] as String,
      name: json['name'] as String,
      summary: json['summary'] as String,
      iconKey: json['iconKey'] as String,
      sortOrder: (json['sortOrder'] as num).toInt(),
    );

Map<String, dynamic> _$ClinicalSystemDtoToJson(_ClinicalSystemDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'summary': instance.summary,
      'iconKey': instance.iconKey,
      'sortOrder': instance.sortOrder,
    };

_ExaminationDto _$ExaminationDtoFromJson(
  Map<String, dynamic> json,
) => _ExaminationDto(
  id: json['id'] as String,
  systemId: json['systemId'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  clinicalPurpose: json['clinicalPurpose'] as String,
  estimatedMinutes: (json['estimatedMinutes'] as num).toInt(),
  difficulty: $enumDecode(_$DifficultyEnumMap, json['difficulty']),
  isFocused: json['isFocused'] as bool? ?? false,
  sortOrder: (json['sortOrder'] as num).toInt(),
  reviewStatus:
      $enumDecodeNullable(_$ReviewStatusEnumMap, json['reviewStatus']) ??
      ReviewStatus.pendingClinicalReview,
  equipment:
      (json['equipment'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  objectives:
      (json['objectives'] as List<dynamic>?)
          ?.map((e) => LearningObjectiveDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LearningObjectiveDto>[],
  sections:
      (json['sections'] as List<dynamic>?)
          ?.map(
            (e) => ExaminationSectionDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <ExaminationSectionDto>[],
  interpretation:
      (json['interpretation'] as List<dynamic>?)
          ?.map(
            (e) => InterpretationFindingDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <InterpretationFindingDto>[],
  completionSteps:
      (json['completionSteps'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$ExaminationDtoToJson(_ExaminationDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'systemId': instance.systemId,
      'title': instance.title,
      'description': instance.description,
      'clinicalPurpose': instance.clinicalPurpose,
      'estimatedMinutes': instance.estimatedMinutes,
      'difficulty': _$DifficultyEnumMap[instance.difficulty]!,
      'isFocused': instance.isFocused,
      'sortOrder': instance.sortOrder,
      'reviewStatus': _$ReviewStatusEnumMap[instance.reviewStatus]!,
      'equipment': instance.equipment,
      'objectives': instance.objectives.map((e) => e.toJson()).toList(),
      'sections': instance.sections.map((e) => e.toJson()).toList(),
      'interpretation': instance.interpretation.map((e) => e.toJson()).toList(),
      'completionSteps': instance.completionSteps,
    };

const _$DifficultyEnumMap = {
  Difficulty.foundation: 'foundation',
  Difficulty.intermediate: 'intermediate',
  Difficulty.advanced: 'advanced',
};

const _$ReviewStatusEnumMap = {
  ReviewStatus.draft: 'draft',
  ReviewStatus.pendingClinicalReview: 'pendingClinicalReview',
  ReviewStatus.approved: 'approved',
};

_LearningObjectiveDto _$LearningObjectiveDtoFromJson(
  Map<String, dynamic> json,
) => _LearningObjectiveDto(
  id: json['id'] as String,
  text: json['text'] as String,
);

Map<String, dynamic> _$LearningObjectiveDtoToJson(
  _LearningObjectiveDto instance,
) => <String, dynamic>{'id': instance.id, 'text': instance.text};

_ExaminationSectionDto _$ExaminationSectionDtoFromJson(
  Map<String, dynamic> json,
) => _ExaminationSectionDto(
  id: json['id'] as String,
  title: json['title'] as String,
  summary: json['summary'] as String,
  patientPositioning: json['patientPositioning'] as String?,
  examinerPositioning: json['examinerPositioning'] as String?,
  subsections:
      (json['subsections'] as List<dynamic>?)
          ?.map(
            (e) => ExaminationSectionDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <ExaminationSectionDto>[],
  steps:
      (json['steps'] as List<dynamic>?)
          ?.map((e) => ExaminationStepDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ExaminationStepDto>[],
);

Map<String, dynamic> _$ExaminationSectionDtoToJson(
  _ExaminationSectionDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'summary': instance.summary,
  'patientPositioning': instance.patientPositioning,
  'examinerPositioning': instance.examinerPositioning,
  'subsections': instance.subsections.map((e) => e.toJson()).toList(),
  'steps': instance.steps.map((e) => e.toJson()).toList(),
};

_ExaminationStepDto _$ExaminationStepDtoFromJson(Map<String, dynamic> json) =>
    _ExaminationStepDto(
      id: json['id'] as String,
      title: json['title'] as String,
      cue: json['cue'] as String,
      technique: json['technique'] as String,
      techniqueSteps:
          (json['techniqueSteps'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      patientPositioning: json['patientPositioning'] as String?,
      examinerPositioning: json['examinerPositioning'] as String?,
      rationale: json['rationale'] as String?,
      normal: json['normal'] as String?,
      abnormal:
          (json['abnormal'] as List<dynamic>?)
              ?.map(
                (e) =>
                    const StepAbnormalityJsonConverter().fromJson(e as Object),
              )
              .toList() ??
          const <StepAbnormality>[],
      mistakes:
          (json['mistakes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      media:
          (json['media'] as List<dynamic>?)
              ?.map((e) => MediaAssetDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <MediaAssetDto>[],
    );

Map<String, dynamic> _$ExaminationStepDtoToJson(_ExaminationStepDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'cue': instance.cue,
      'technique': instance.technique,
      'techniqueSteps': instance.techniqueSteps,
      'patientPositioning': instance.patientPositioning,
      'examinerPositioning': instance.examinerPositioning,
      'rationale': instance.rationale,
      'normal': instance.normal,
      'abnormal': instance.abnormal
          .map(const StepAbnormalityJsonConverter().toJson)
          .toList(),
      'mistakes': instance.mistakes,
      'media': instance.media.map((e) => e.toJson()).toList(),
    };

_ClinicalSignDto _$ClinicalSignDtoFromJson(Map<String, dynamic> json) =>
    _ClinicalSignDto(
      id: json['id'] as String,
      systemId: json['systemId'] as String,
      name: json['name'] as String,
      definition: json['definition'] as String,
      howToIdentify: json['howToIdentify'] as String,
      examinationTechnique: json['examinationTechnique'] as String,
      normalVsAbnormal: json['normalVsAbnormal'] as String?,
      clinicalSignificance: json['clinicalSignificance'] as String,
      commonAssociations:
          (json['commonAssociations'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      linkedExaminationIds:
          (json['linkedExaminationIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      media:
          (json['media'] as List<dynamic>?)
              ?.map((e) => MediaAssetDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <MediaAssetDto>[],
      reviewStatus:
          $enumDecodeNullable(_$ReviewStatusEnumMap, json['reviewStatus']) ??
          ReviewStatus.pendingClinicalReview,
      sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ClinicalSignDtoToJson(_ClinicalSignDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'systemId': instance.systemId,
      'name': instance.name,
      'definition': instance.definition,
      'howToIdentify': instance.howToIdentify,
      'examinationTechnique': instance.examinationTechnique,
      'normalVsAbnormal': instance.normalVsAbnormal,
      'clinicalSignificance': instance.clinicalSignificance,
      'commonAssociations': instance.commonAssociations,
      'linkedExaminationIds': instance.linkedExaminationIds,
      'media': instance.media.map((e) => e.toJson()).toList(),
      'reviewStatus': _$ReviewStatusEnumMap[instance.reviewStatus]!,
      'sortOrder': instance.sortOrder,
    };

_MediaAssetDto _$MediaAssetDtoFromJson(Map<String, dynamic> json) =>
    _MediaAssetDto(
      id: json['id'] as String,
      type: $enumDecode(_$MediaTypeEnumMap, json['type']),
      title: json['title'] as String,
      caption: json['caption'] as String,
      assetPath: json['assetPath'] as String?,
      remoteUrl: json['remoteUrl'] as String?,
      isPlaceholder: json['isPlaceholder'] as bool? ?? true,
      guideSteps:
          (json['guideSteps'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$MediaAssetDtoToJson(_MediaAssetDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$MediaTypeEnumMap[instance.type]!,
      'title': instance.title,
      'caption': instance.caption,
      'assetPath': instance.assetPath,
      'remoteUrl': instance.remoteUrl,
      'isPlaceholder': instance.isPlaceholder,
      'guideSteps': instance.guideSteps,
    };

const _$MediaTypeEnumMap = {
  MediaType.illustration: 'illustration',
  MediaType.video: 'video',
  MediaType.interactiveGuide: 'interactiveGuide',
};

_InterpretationFindingDto _$InterpretationFindingDtoFromJson(
  Map<String, dynamic> json,
) => _InterpretationFindingDto(
  id: json['id'] as String,
  finding: json['finding'] as String,
  category: $enumDecode(_$FindingCategoryEnumMap, json['category']),
  significance: json['significance'] as String,
  linkedSignId: json['linkedSignId'] as String?,
);

Map<String, dynamic> _$InterpretationFindingDtoToJson(
  _InterpretationFindingDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'finding': instance.finding,
  'category': _$FindingCategoryEnumMap[instance.category]!,
  'significance': instance.significance,
  'linkedSignId': instance.linkedSignId,
};

const _$FindingCategoryEnumMap = {
  FindingCategory.normal: 'normal',
  FindingCategory.abnormal: 'abnormal',
};
