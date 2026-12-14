// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'step_abnormality.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StepAbnormality _$StepAbnormalityFromJson(Map<String, dynamic> json) =>
    _StepAbnormality(
      title: json['title'] as String,
      features: json['features'] as String?,
      significance: json['significance'] as String?,
      linkedSignId: json['linkedSignId'] as String?,
    );

Map<String, dynamic> _$StepAbnormalityToJson(_StepAbnormality instance) =>
    <String, dynamic>{
      'title': instance.title,
      'features': instance.features,
      'significance': instance.significance,
      'linkedSignId': instance.linkedSignId,
    };
