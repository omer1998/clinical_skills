import 'package:clinical_examination/features/examination_library/domain/entities/clinical_system.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/examination_summary.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'system_catalogue.freezed.dart';

/// A clinical system with its examinations split by type.
@freezed
abstract class SystemCatalogue with _$SystemCatalogue {
  const factory SystemCatalogue({
    required ClinicalSystem system,
    required List<ExaminationSummary> comprehensiveExaminations,
    required List<ExaminationSummary> focusedExaminations,
  }) = _SystemCatalogue;
}
