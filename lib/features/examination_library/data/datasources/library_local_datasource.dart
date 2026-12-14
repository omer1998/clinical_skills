import 'package:clinical_examination/core/database/app_database.dart';
import 'package:clinical_examination/core/errors/exceptions.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/clinical_system.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/examination_query.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/examination_summary.dart';
import 'package:drift/drift.dart';

/// Reads clinical systems and examination summaries from Drift.
class LibraryLocalDatasource {
  const LibraryLocalDatasource(this._db);

  final AppDatabase _db;

  Future<List<ClinicalSystem>> fetchClinicalSystems() async {
    final systems = await (_db.select(_db.clinicalSystems)
          ..orderBy([(row) => OrderingTerm.asc(row.sortOrder)]))
        .get();

    final examinations = await _db.select(_db.examinations).get();
    final countsBySystem = <String, int>{};
    for (final exam in examinations) {
      countsBySystem.update(
        exam.systemId,
        (count) => count + 1,
        ifAbsent: () => 1,
      );
    }

    final updatedBySystem = await _fetchUpdatedAtBySystem();

    return systems
        .map(
          (row) => ClinicalSystem(
            id: row.id,
            name: row.name,
            summary: row.summary,
            iconKey: row.iconKey,
            examinationCount: countsBySystem[row.id] ?? 0,
            lastUpdatedAt: updatedBySystem[row.id],
          ),
        )
        .toList();
  }

  Future<ClinicalSystem> fetchClinicalSystem(String systemId) async {
    final row = await (_db.select(_db.clinicalSystems)
          ..where((system) => system.id.equals(systemId)))
        .getSingleOrNull();
    if (row == null) {
      throw NotFoundException('Clinical system "$systemId" was not found.');
    }

    final exams = await (_db.select(_db.examinations)
          ..where((exam) => exam.systemId.equals(systemId)))
        .get();
    final bundle = await (_db.select(_db.contentBundles)
          ..where((b) => b.id.equals('bundle.$systemId')))
        .getSingleOrNull();

    return ClinicalSystem(
      id: row.id,
      name: row.name,
      summary: row.summary,
      iconKey: row.iconKey,
      examinationCount: exams.length,
      lastUpdatedAt: bundle?.importedAt,
    );
  }

  Future<Map<String, DateTime>> _fetchUpdatedAtBySystem() async {
    final bundles = await _db.select(_db.contentBundles).get();
    final map = <String, DateTime>{};
    for (final bundle in bundles) {
      const prefix = 'bundle.';
      final systemId = bundle.id.startsWith(prefix)
          ? bundle.id.substring(prefix.length)
          : bundle.id;
      map[systemId] = bundle.importedAt;
    }
    return map;
  }

  Future<List<ExaminationSummary>> fetchSystemExaminations(
    String systemId,
  ) async {
    final system = await (_db.select(_db.clinicalSystems)
          ..where((row) => row.id.equals(systemId)))
        .getSingleOrNull();
    if (system == null) {
      throw NotFoundException('Clinical system "$systemId" was not found.');
    }

    final exams = await (_db.select(_db.examinations)
          ..where((row) => row.systemId.equals(systemId))
          ..orderBy([(row) => OrderingTerm.asc(row.sortOrder)]))
        .get();

    final stepCounts = await _fetchStepCountsByExamination();
    return exams
        .map(
          (exam) => _toSummary(
            exam,
            systemName: system.name,
            stepCount: stepCounts[exam.id] ?? 0,
          ),
        )
        .toList();
  }

  Future<List<ExaminationSummary>> searchExaminations(
    ExaminationQuery query,
  ) async {
    final systems = await _db.select(_db.clinicalSystems).get();
    final systemNames = {for (final s in systems) s.id: s.name};

    final exams = await (_db.select(_db.examinations)
          ..orderBy([(row) => OrderingTerm.asc(row.sortOrder)]))
        .get();

    final stepCounts = await _fetchStepCountsByExamination();
    final needle = query.normalizedText.toLowerCase();

    return exams.where((exam) {
      final stepCount = stepCounts[exam.id] ?? 0;
      final matchesScope = switch (query.scope) {
        ExaminationScope.all => true,
        ExaminationScope.ready => stepCount > 0,
        ExaminationScope.comprehensive => !exam.isFocused,
        ExaminationScope.focused => exam.isFocused,
      };
      if (!matchesScope) return false;
      if (needle.isEmpty) return true;

      final systemName = (systemNames[exam.systemId] ?? '').toLowerCase();
      return exam.title.toLowerCase().contains(needle) ||
          exam.description.toLowerCase().contains(needle) ||
          systemName.contains(needle);
    }).map(
      (exam) => _toSummary(
        exam,
        systemName: systemNames[exam.systemId] ?? '',
        stepCount: stepCounts[exam.id] ?? 0,
      ),
    ).toList();
  }

  Future<Map<String, int>> _fetchStepCountsByExamination() async {
    final steps = await _db.select(_db.examinationSteps).get();
    final counts = <String, int>{};
    for (final step in steps) {
      counts.update(
        step.examinationId,
        (count) => count + 1,
        ifAbsent: () => 1,
      );
    }
    return counts;
  }

  ExaminationSummary _toSummary(
    ExaminationRow row, {
    required String systemName,
    required int stepCount,
  }) {
    return ExaminationSummary(
      id: row.id,
      systemId: row.systemId,
      systemName: systemName,
      title: row.title,
      description: row.description,
      difficulty: row.difficulty,
      estimatedMinutes: row.estimatedMinutes,
      isFocused: row.isFocused,
      reviewStatus: row.reviewStatus,
      stepCount: stepCount,
    );
  }
}
