import 'package:clinical_examination/core/database/app_database.dart';
import 'package:clinical_examination/features/examination_framework/domain/entities/examination_framework.dart';
import 'package:drift/drift.dart';

/// Assembles the hierarchical examination framework from Drift tables.
class FrameworkLocalDatasource {
  const FrameworkLocalDatasource(this._db);

  final AppDatabase _db;

  Future<ExaminationFramework> fetchFramework(String examinationId) async {
    final sectionRows =
        await (_db.select(_db.examinationSections)
              ..where((row) => row.examinationId.equals(examinationId))
              ..orderBy([(row) => OrderingTerm.asc(row.sortOrder)]))
            .get();

    final stepRows =
        await (_db.select(_db.examinationSteps)
              ..where((row) => row.examinationId.equals(examinationId))
              ..orderBy([(row) => OrderingTerm.asc(row.sequenceIndex)]))
            .get();

    final mediaRows = await (_db.select(
      _db.mediaAssets,
    )..where((row) => row.examinationId.equals(examinationId))).get();
    final stepIdsWithMedia = mediaRows
        .map((row) => row.stepId)
        .whereType<String>()
        .toSet();

    final stepsBySection = <String, List<FrameworkStepRef>>{};
    for (final row in stepRows) {
      stepsBySection
          .putIfAbsent(row.sectionId, () => [])
          .add(
            FrameworkStepRef(
              id: row.id,
              sequenceIndex: row.sequenceIndex,
              title: row.title,
              revisionCue: row.cue,
              hasMedia: stepIdsWithMedia.contains(row.id),
            ),
          );
    }

    final childrenByParent = <String?, List<ExaminationSectionRow>>{};
    for (final row in sectionRows) {
      childrenByParent.putIfAbsent(row.parentSectionId, () => []).add(row);
    }

    FrameworkSection buildNode(
      ExaminationSectionRow row, {
      required int rootSectionIndex,
    }) {
      final childRows = childrenByParent[row.id] ?? const [];
      return FrameworkSection(
        id: row.id,
        title: row.title,
        summary: row.summary,
        rootSectionIndex: rootSectionIndex,
        steps: stepsBySection[row.id] ?? const [],
        subsections: childRows
            .map(
              (child) => buildNode(child, rootSectionIndex: rootSectionIndex),
            )
            .toList(),
      );
    }

    final roots = childrenByParent[null] ?? const [];
    final sections = [
      for (final (index, root) in roots.indexed)
        buildNode(root, rootSectionIndex: index),
    ];

    return ExaminationFramework(
      examinationId: examinationId,
      sections: sections,
    );
  }
}
