import 'package:clinical_examination/core/constants/app_constants.dart';
import 'package:clinical_examination/core/database/app_database.dart';
import 'package:clinical_examination/core/utils/app_clock.dart';
import 'package:clinical_examination/features/progress/domain/entities/study_progress.dart';
import 'package:drift/drift.dart';

class ProgressLocalDatasource {
  const ProgressLocalDatasource({
    required this._db,
    required this._clock,
  });

  final AppDatabase _db;
  final AppClock _clock;

  Future<void> recordExaminationVisit(String examinationId) async {
    final now = _clock.now();
    final existing = await (_db.select(_db.examinationVisits)
          ..where((row) => row.examinationId.equals(examinationId)))
        .getSingleOrNull();

    if (existing == null) {
      await _db.into(_db.examinationVisits).insert(
            ExaminationVisitsCompanion.insert(
              examinationId: examinationId,
              firstOpenedAt: now,
              lastOpenedAt: now,
            ),
          );
    } else {
      await (_db.update(_db.examinationVisits)
            ..where((row) => row.examinationId.equals(examinationId)))
          .write(
        ExaminationVisitsCompanion(
          lastOpenedAt: Value(now),
          openCount: Value(existing.openCount + 1),
        ),
      );
    }
  }

  /// Toggles completion for [stepId] and returns the new completion state.
  Future<bool> toggleStepCompletion({
    required String examinationId,
    required String stepId,
  }) async {
    final existing = await (_db.select(_db.stepCompletions)
          ..where((row) => row.stepId.equals(stepId)))
        .getSingleOrNull();

    if (existing != null) {
      await (_db.delete(_db.stepCompletions)
            ..where((row) => row.stepId.equals(stepId)))
          .go();
      return false;
    }

    await _db.into(_db.stepCompletions).insert(
          StepCompletionsCompanion.insert(
            stepId: stepId,
            examinationId: examinationId,
            completedAt: _clock.now(),
          ),
        );
    return true;
  }

  Stream<Set<String>> watchCompletedStepIds(String examinationId) {
    return (_db.select(_db.stepCompletions)
          ..where((row) => row.examinationId.equals(examinationId)))
        .watch()
        .map((rows) => rows.map((row) => row.stepId).toSet());
  }

  /// Emits the current [OverallProgress] immediately and again whenever any
  /// visit or step-completion row changes.
  Stream<OverallProgress> watchOverallProgress() async* {
    yield await fetchOverallProgress();
    await for (final _ in _db.tableUpdates(
      TableUpdateQuery.onAllTables([
        _db.examinationVisits,
        _db.stepCompletions,
      ]),
    )) {
      yield await fetchOverallProgress();
    }
  }

  Future<OverallProgress> fetchOverallProgress() async {
    final systems = await _db.select(_db.clinicalSystems).get();
    final systemNames = {for (final s in systems) s.id: s.name};

    final examinations = await _db.select(_db.examinations).get();
    final examsById = {for (final e in examinations) e.id: e};

    final steps = await _db.select(_db.examinationSteps).get();
    final validStepIds = {for (final step in steps) step.id};
    final totalStepsByExam = <String, int>{};
    for (final step in steps) {
      totalStepsByExam.update(
        step.examinationId,
        (count) => count + 1,
        ifAbsent: () => 1,
      );
    }

    // Ignore completions for steps removed in a newer content bundle so counts
    // never exceed totalSteps.
    final allCompletions = await _db.select(_db.stepCompletions).get();
    final completions = allCompletions
        .where((completion) => validStepIds.contains(completion.stepId))
        .toList();
    final completedStepsByExam = <String, int>{};
    for (final completion in completions) {
      completedStepsByExam.update(
        completion.examinationId,
        (count) => count + 1,
        ifAbsent: () => 1,
      );
    }

    final visits = await (_db.select(_db.examinationVisits)
          ..orderBy([(row) => OrderingTerm.desc(row.lastOpenedAt)]))
        .get();

    final now = _clock.now();
    final recent = <ExaminationProgress>[];
    final dueForRevision = <ExaminationProgress>[];

    for (final visit in visits) {
      final exam = examsById[visit.examinationId];
      if (exam == null) continue;

      final progress = ExaminationProgress(
        examinationId: exam.id,
        examinationTitle: exam.title,
        systemId: exam.systemId,
        systemName: systemNames[exam.systemId] ?? '',
        completedSteps: completedStepsByExam[exam.id] ?? 0,
        totalSteps: totalStepsByExam[exam.id] ?? 0,
        lastOpenedAt: visit.lastOpenedAt,
      );

      if (recent.length < AppConstants.recentExaminationLimit) {
        recent.add(progress);
      }

      final elapsed = now.difference(visit.lastOpenedAt);
      if (elapsed >= AppConstants.revisionInterval ||
          (progress.totalSteps > 0 && !progress.isCompleted)) {
        dueForRevision.add(progress);
      }
    }

    var completedExamsCount = 0;
    for (final entry in totalStepsByExam.entries) {
      final completed = completedStepsByExam[entry.key] ?? 0;
      if (entry.value > 0 && completed >= entry.value) {
        completedExamsCount++;
      }
    }

    return OverallProgress(
      studiedExaminations: visits.length,
      completedExaminations: completedExamsCount,
      totalDetailedExaminations: totalStepsByExam.length,
      completedSteps: completions.length,
      totalSteps: steps.length,
      recentExaminations: recent,
      dueForRevision: dueForRevision,
    );
  }
}
