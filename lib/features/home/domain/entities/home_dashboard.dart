import 'package:clinical_examination/features/examination_library/domain/entities/clinical_system.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/examination_summary.dart';
import 'package:clinical_examination/features/progress/domain/entities/study_progress.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_dashboard.freezed.dart';

/// Composed data rendered by the Home screen.
@freezed
abstract class HomeDashboard with _$HomeDashboard {
  const factory HomeDashboard({
    required OverallProgress progress,
    required List<ClinicalSystem> systems,
    ExaminationSummary? featuredExamination,
  }) = _HomeDashboard;
}
