import 'package:clinical_examination/core/content/content_enums.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'examination_detail.freezed.dart';

@freezed
abstract class InterpretationFinding with _$InterpretationFinding {
  const factory InterpretationFinding({
    required String id,
    required String finding,
    required FindingCategory category,
    required String significance,
    String? linkedSignId,
  }) = _InterpretationFinding;
}

@freezed
abstract class ExaminationDetail with _$ExaminationDetail {
  const ExaminationDetail._();

  const factory ExaminationDetail({
    required String id,
    required String systemId,
    required String systemName,
    required String title,
    required String description,
    required String clinicalPurpose,
    required int estimatedMinutes,
    required Difficulty difficulty,
    required bool isFocused,
    required ReviewStatus reviewStatus,
    required List<String> equipment,
    required List<String> learningObjectives,
    required List<InterpretationFinding> interpretationFindings,
    required List<String> completionSteps,
    required int stepCount,
  }) = _ExaminationDetail;

  List<InterpretationFinding> get normalFindings => interpretationFindings
      .where((item) => item.category == FindingCategory.normal)
      .toList();

  List<InterpretationFinding> get abnormalFindings => interpretationFindings
      .where((item) => item.category == FindingCategory.abnormal)
      .toList();
}
