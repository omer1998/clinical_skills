import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/examination_query.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/examination_summary.dart';
import 'package:clinical_examination/features/examination_library/domain/repositories/library_repository.dart';
import 'package:clinical_examination/features/home/domain/entities/home_dashboard.dart';
import 'package:clinical_examination/features/progress/domain/repositories/progress_repository.dart';

/// Assembles the Home dashboard from the library and progress repositories.
class GetHomeDashboard {
  const GetHomeDashboard({
    required this._libraryRepository,
    required this._progressRepository,
  });

  final LibraryRepository _libraryRepository;
  final ProgressRepository _progressRepository;

  Future<Result<HomeDashboard>> call() async {
    final systemsResult = await _libraryRepository.getClinicalSystems();
    final systems = switch (systemsResult) {
      Success(:final value) => value,
      Failed(:final failure) => returnFailure(failure),
    };
    if (systems == null) {
      return switch (systemsResult) {
        Failed(:final failure) => Failed(failure),
        Success() => throw StateError('Unreachable'),
      };
    }

    final progressResult = await _progressRepository.getOverallProgress();
    final progress = switch (progressResult) {
      Success(:final value) => value,
      Failed(:final failure) => returnFailure(failure),
    };
    if (progress == null) {
      return switch (progressResult) {
        Failed(:final failure) => Failed(failure),
        Success() => throw StateError('Unreachable'),
      };
    }

    final examsResult = await _libraryRepository.searchExaminations(
      const ExaminationQuery(),
    );
    ExaminationSummary? featured;
    examsResult.fold(
      onSuccess: (exams) {
        for (final exam in exams) {
          if (exam.hasDetailedContent) {
            featured = exam;
            break;
          }
        }
        featured ??= exams.isNotEmpty ? exams.first : null;
      },
      onFailure: (_) {},
    );

    return Success(
      HomeDashboard(
        progress: progress,
        systems: systems,
        featuredExamination: featured,
      ),
    );
  }

  Null returnFailure(Object _) => null;
}
