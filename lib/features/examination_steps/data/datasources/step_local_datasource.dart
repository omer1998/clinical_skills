import 'package:clinical_examination/core/content/models/media_item.dart';
import 'package:clinical_examination/core/database/app_database.dart';
import 'package:clinical_examination/core/errors/exceptions.dart';
import 'package:clinical_examination/features/examination_steps/domain/entities/examination_step.dart';
import 'package:drift/drift.dart';

class StepLocalDatasource {
  const StepLocalDatasource(this._db);

  final AppDatabase _db;

  Future<ExaminationStep> fetchStep({
    required String examinationId,
    required String stepId,
  }) async {
    final exam = await (_db.select(
      _db.examinations,
    )..where((row) => row.id.equals(examinationId))).getSingleOrNull();
    if (exam == null) {
      throw NotFoundException('Examination "$examinationId" was not found.');
    }

    final allSteps =
        await (_db.select(_db.examinationSteps)
              ..where((row) => row.examinationId.equals(examinationId))
              ..orderBy([(row) => OrderingTerm.asc(row.sequenceIndex)]))
            .get();

    final currentIndex = allSteps.indexWhere((row) => row.id == stepId);
    if (currentIndex == -1) {
      throw NotFoundException('Examination step "$stepId" was not found.');
    }

    final row = allSteps[currentIndex];
    final previousStepId = currentIndex > 0
        ? allSteps[currentIndex - 1].id
        : null;
    final nextStepId = currentIndex < allSteps.length - 1
        ? allSteps[currentIndex + 1].id
        : null;

    final sections =
        await (_db.select(_db.examinationSections)
              ..where((section) => section.examinationId.equals(examinationId))
              ..orderBy([(section) => OrderingTerm.asc(section.sortOrder)]))
            .get();
    final sectionsById = {for (final s in sections) s.id: s};
    final rootSections = sections
        .where((section) => section.parentSectionId == null)
        .toList();

    final currentSection = sectionsById[row.sectionId];
    final rootSectionId = _resolveRootSectionId(row.sectionId, sectionsById);
    final rootIndex = rootSections.indexWhere((s) => s.id == rootSectionId);

    final mediaRows =
        await (_db.select(_db.mediaAssets)
              ..where((media) => media.stepId.equals(stepId))
              ..orderBy([(media) => OrderingTerm.asc(media.sortOrder)]))
            .get();

    return ExaminationStep(
      id: row.id,
      examinationId: examinationId,
      examinationTitle: exam.title,
      sectionTitle: currentSection?.title ?? '',
      rootSectionIndex: rootIndex < 0 ? 0 : rootIndex,
      sequenceIndex: row.sequenceIndex,
      totalStepsInExamination: allSteps.length,
      title: row.title,
      cue: row.cue,
      technique: row.technique,
      techniqueSteps: row.techniqueSteps,
      patientPositioning: row.patientPositioning,
      examinerPositioning: row.examinerPositioning,
      rationale: row.rationale,
      normal: row.normal,
      abnormal: row.abnormal,
      mistakes: row.mistakes,
      media: mediaRows
          .map(
            (m) => MediaItem(
              id: m.id,
              type: m.type,
              title: m.title,
              caption: m.caption,
              assetPath: m.assetPath,
              remoteUrl: m.remoteUrl,
              isPlaceholder: m.isPlaceholder,
              guideSteps: m.guideSteps,
            ),
          )
          .toList(),
      previousStepId: previousStepId,
      nextStepId: nextStepId,
    );
  }

  String _resolveRootSectionId(
    String sectionId,
    Map<String, ExaminationSectionRow> sectionsById,
  ) {
    var current = sectionsById[sectionId];
    while (current?.parentSectionId != null) {
      final parent = sectionsById[current!.parentSectionId];
      if (parent == null) break;
      current = parent;
    }
    return current?.id ?? sectionId;
  }
}
