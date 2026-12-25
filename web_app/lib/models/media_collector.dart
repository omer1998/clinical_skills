import '../models/clinical_models.dart';

/// Pure helpers that recursively collect all `ClinicalMedia` items owned by
/// a Step, Section (including nested Subsections), Examination, Clinical Sign,
/// or entire Clinical Bundle so cascading deletes never orphan Storage files.
abstract final class MediaCollector {
  static List<ClinicalMedia> fromStep(ExamStep step) => List.of(step.media);

  static List<ClinicalMedia> fromSection(ExamSection section) {
    final result = <ClinicalMedia>[];
    for (final step in section.steps) {
      result.addAll(step.media);
    }
    for (final sub in section.subsections) {
      result.addAll(fromSection(sub));
    }
    return result;
  }

  static List<ClinicalMedia> fromExamination(ClinicalExamination exam) {
    final result = <ClinicalMedia>[];
    for (final sec in exam.sections) {
      result.addAll(fromSection(sec));
    }
    return result;
  }

  static List<ClinicalMedia> fromSign(ClinicalSign sign) => List.of(sign.media);

  static List<ClinicalMedia> fromBundle(ClinicalBundle bundle) {
    final result = <ClinicalMedia>[];
    for (final exam in bundle.examinations) {
      result.addAll(fromExamination(exam));
    }
    for (final sign in bundle.clinicalSigns) {
      result.addAll(fromSign(sign));
    }
    return result;
  }
}
