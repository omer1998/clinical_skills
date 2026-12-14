import 'package:clinical_examination/core/content/models/media_item.dart';
import 'package:clinical_examination/core/content/models/step_abnormality.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'examination_step.freezed.dart';

@freezed
abstract class ExaminationStep with _$ExaminationStep {
  const factory ExaminationStep({
    required String id,
    required String examinationId,
    required String examinationTitle,
    required String sectionTitle,
    required int rootSectionIndex,
    required int sequenceIndex,
    required int totalStepsInExamination,
    required String title,
    required String cue,
    required String technique,
    required List<String> techniqueSteps,
    String? patientPositioning,
    String? examinerPositioning,
    String? rationale,
    String? normal,
    required List<StepAbnormality> abnormal,
    required List<String> mistakes,
    required List<MediaItem> media,
    String? previousStepId,
    String? nextStepId,
  }) = _ExaminationStep;
}
