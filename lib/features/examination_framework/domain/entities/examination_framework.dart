import 'package:freezed_annotation/freezed_annotation.dart';

part 'examination_framework.freezed.dart';

/// Lightweight reference to a step inside the hierarchical framework.
@freezed
abstract class FrameworkStepRef with _$FrameworkStepRef {
  const factory FrameworkStepRef({
    required String id,
    required int sequenceIndex,
    required String title,
    required String revisionCue,
    required bool hasMedia,
  }) = _FrameworkStepRef;
}

/// Recursive node representing a major section or subsection.
@freezed
abstract class FrameworkSection with _$FrameworkSection {
  const FrameworkSection._();

  const factory FrameworkSection({
    required String id,
    required String title,
    required String summary,
    required int rootSectionIndex,
    @Default(<FrameworkStepRef>[]) List<FrameworkStepRef> steps,
    @Default(<FrameworkSection>[]) List<FrameworkSection> subsections,
  }) = _FrameworkSection;

  int get totalStepCount =>
      steps.length +
      subsections.fold(0, (sum, sub) => sum + sub.totalStepCount);

  List<FrameworkStepRef> get allSteps => [
        ...steps,
        for (final sub in subsections) ...sub.allSteps,
      ];
}

@freezed
abstract class ExaminationFramework with _$ExaminationFramework {
  const ExaminationFramework._();

  const factory ExaminationFramework({
    required String examinationId,
    required List<FrameworkSection> sections,
  }) = _ExaminationFramework;

  int get totalStepCount =>
      sections.fold(0, (sum, section) => sum + section.totalStepCount);

  bool get isEmpty => sections.isEmpty;

  FrameworkStepRef? get firstStep {
    for (final section in sections) {
      final steps = section.allSteps;
      if (steps.isNotEmpty) return steps.first;
    }
    return null;
  }
}
