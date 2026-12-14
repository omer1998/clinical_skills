import 'package:clinical_examination/core/content/models/content_bundle_dto.dart';
import 'package:clinical_examination/core/database/app_database.dart';
import 'package:drift/drift.dart';

/// Writes a content bundle into the local database inside one transaction.
///
/// Safety rules:
/// * Called only when a bundle's top-level `version` is newer than the
///   installed version in `ContentBundles`.
/// * Existing content from other bundles is never deleted.
/// * Student tables are never touched.
class ContentImporter {
  const ContentImporter(this._db);

  final AppDatabase _db;

  Future<void> importBundle(ContentBundleDto bundle) {
    return _db.transaction(() async {
      for (final system in bundle.systems) {
        await _upsertSystem(system);
      }

      final systemIds = bundle.systems.map((s) => s.id).toSet();
      if (systemIds.isNotEmpty) {
        await _pruneRemovedExaminations(
          systemIds: systemIds,
          keepExaminationIds: bundle.examinations.map((e) => e.id).toSet(),
        );
        await _pruneRemovedClinicalSigns(
          systemIds: systemIds,
          keepSignIds: bundle.clinicalSigns.map((s) => s.id).toSet(),
        );
      }

      for (final examination in bundle.examinations) {
        await _replaceExamination(examination);
      }

      final validExamIds = (await _db.select(_db.examinations).get())
          .map((e) => e.id)
          .toSet();
      for (final sign in bundle.clinicalSigns) {
        await _replaceClinicalSign(sign, validExamIds: validExamIds);
      }
    });
  }

  /// Removes a clinical system and all its examinations/signs/media from the
  /// local Drift cache when that bundle has been deleted in Supabase.
  /// Student tables are never touched.
  Future<void> deleteBundleSystem(String bundleId) {
    const prefix = 'bundle.';
    final systemId = bundleId.startsWith(prefix)
        ? bundleId.substring(prefix.length)
        : bundleId;

    return _db.transaction(() async {
      await _pruneRemovedExaminations(
        systemIds: {systemId},
        keepExaminationIds: const {},
      );
      await _pruneRemovedClinicalSigns(
        systemIds: {systemId},
        keepSignIds: const {},
      );
      await (_db.delete(_db.clinicalSystems)
            ..where((sys) => sys.id.equals(systemId)))
          .go();
      await (_db.delete(_db.contentBundles)
            ..where((row) => row.id.equals(bundleId)))
          .go();
    });
  }

  Future<void> _pruneRemovedExaminations({
    required Set<String> systemIds,
    required Set<String> keepExaminationIds,
  }) async {
    final existing = await (_db.select(
      _db.examinations,
    )..where((row) => row.systemId.isIn(systemIds))).get();
    for (final row in existing) {
      if (keepExaminationIds.contains(row.id)) continue;
      await _deleteExaminationChildren(row.id);
      await (_db.delete(
        _db.clinicalSignExaminationLinks,
      )..where((link) => link.examinationId.equals(row.id))).go();
      await (_db.delete(
        _db.examinations,
      )..where((exam) => exam.id.equals(row.id))).go();
    }
  }

  Future<void> _pruneRemovedClinicalSigns({
    required Set<String> systemIds,
    required Set<String> keepSignIds,
  }) async {
    final existing = await (_db.select(
      _db.clinicalSigns,
    )..where((row) => row.systemId.isIn(systemIds))).get();
    for (final row in existing) {
      if (keepSignIds.contains(row.id)) continue;
      await (_db.delete(
        _db.clinicalSignExaminationLinks,
      )..where((link) => link.signId.equals(row.id))).go();
      await (_db.delete(
        _db.mediaAssets,
      )..where((media) => media.signId.equals(row.id))).go();
      await (_db.delete(
        _db.clinicalSigns,
      )..where((sign) => sign.id.equals(row.id))).go();
    }
  }

  Future<void> _upsertSystem(ClinicalSystemDto system) {
    return _db
        .into(_db.clinicalSystems)
        .insertOnConflictUpdate(
          ClinicalSystemsCompanion.insert(
            id: system.id,
            name: system.name,
            summary: system.summary,
            iconKey: system.iconKey,
            sortOrder: system.sortOrder,
          ),
        );
  }

  Future<void> _replaceExamination(ExaminationDto examination) async {
    await _db
        .into(_db.examinations)
        .insertOnConflictUpdate(
          ExaminationsCompanion.insert(
            id: examination.id,
            systemId: examination.systemId,
            title: examination.title,
            description: examination.description,
            clinicalPurpose: examination.clinicalPurpose,
            estimatedMinutes: examination.estimatedMinutes,
            difficulty: examination.difficulty,
            isFocused: Value(examination.isFocused),
            equipment: Value(examination.equipment),
            completionSteps: examination.completionSteps,
            reviewStatus: examination.reviewStatus,
            sortOrder: examination.sortOrder,
          ),
        );
    await _deleteExaminationChildren(examination.id);
    await _insertObjectives(examination);
    await _insertFramework(examination);
    await _insertInterpretation(examination);
  }

  Future<void> _deleteExaminationChildren(String examinationId) async {
    await (_db.delete(
      _db.mediaAssets,
    )..where((row) => row.examinationId.equals(examinationId))).go();
    await (_db.delete(
      _db.examinationSteps,
    )..where((row) => row.examinationId.equals(examinationId))).go();
    await (_db.delete(
      _db.examinationSections,
    )..where((row) => row.examinationId.equals(examinationId))).go();
    await (_db.delete(
      _db.learningObjectives,
    )..where((row) => row.examinationId.equals(examinationId))).go();
    await (_db.delete(
      _db.interpretationFindings,
    )..where((row) => row.examinationId.equals(examinationId))).go();
  }

  Future<void> _insertObjectives(ExaminationDto examination) async {
    for (final (index, objective) in examination.objectives.indexed) {
      await _db
          .into(_db.learningObjectives)
          .insert(
            LearningObjectivesCompanion.insert(
              id: objective.id,
              examinationId: examination.id,
              objective: objective.text,
              sortOrder: index,
            ),
          );
    }
  }

  /// Inserts the section tree depth-first, inheriting section-level
  /// positioning onto child subsections and steps unless overridden.
  Future<void> _insertFramework(ExaminationDto examination) async {
    var sequenceIndex = 0;

    Future<void> insertSection(
      ExaminationSectionDto section, {
      required String? parentSectionId,
      required int sortOrder,
      required String? inheritedPatient,
      required String? inheritedExaminer,
    }) async {
      final sectionPatient = section.patientPositioning ?? inheritedPatient;
      final sectionExaminer = section.examinerPositioning ?? inheritedExaminer;

      await _db
          .into(_db.examinationSections)
          .insert(
            ExaminationSectionsCompanion.insert(
              id: section.id,
              examinationId: examination.id,
              parentSectionId: Value(parentSectionId),
              title: section.title,
              summary: section.summary,
              sortOrder: sortOrder,
            ),
          );
      for (final step in section.steps) {
        await _insertStep(
          step,
          examinationId: examination.id,
          sectionId: section.id,
          sequenceIndex: sequenceIndex++,
          inheritedPatient: sectionPatient,
          inheritedExaminer: sectionExaminer,
        );
      }
      for (final (index, subsection) in section.subsections.indexed) {
        await insertSection(
          subsection,
          parentSectionId: section.id,
          sortOrder: index,
          inheritedPatient: sectionPatient,
          inheritedExaminer: sectionExaminer,
        );
      }
    }

    for (final (index, section) in examination.sections.indexed) {
      await insertSection(
        section,
        parentSectionId: null,
        sortOrder: index,
        inheritedPatient: null,
        inheritedExaminer: null,
      );
    }
  }

  Future<void> _insertStep(
    ExaminationStepDto step, {
    required String examinationId,
    required String sectionId,
    required int sequenceIndex,
    required String? inheritedPatient,
    required String? inheritedExaminer,
  }) async {
    await _db
        .into(_db.examinationSteps)
        .insert(
          ExaminationStepsCompanion.insert(
            id: step.id,
            examinationId: examinationId,
            sectionId: sectionId,
            sequenceIndex: sequenceIndex,
            title: step.title,
            cue: step.cue,
            technique: step.technique,
            techniqueSteps: Value(step.techniqueSteps),
            patientPositioning: Value(
              step.patientPositioning ?? inheritedPatient,
            ),
            examinerPositioning: Value(
              step.examinerPositioning ?? inheritedExaminer,
            ),
            rationale: Value(step.rationale),
            normal: Value(step.normal),
            abnormal: step.abnormal,
            mistakes: step.mistakes,
          ),
        );
    for (final (index, media) in step.media.indexed) {
      await _db
          .into(_db.mediaAssets)
          .insertOnConflictUpdate(
            MediaAssetsCompanion.insert(
              id: media.id,
              examinationId: Value(examinationId),
              stepId: Value(step.id),
              type: media.type,
              title: media.title,
              caption: media.caption,
              assetPath: Value(media.assetPath),
              remoteUrl: Value(media.remoteUrl),
              isPlaceholder: Value(media.isPlaceholder),
              guideSteps: Value(media.guideSteps),
              sortOrder: index,
            ),
          );
    }
  }

  Future<void> _insertInterpretation(ExaminationDto examination) async {
    for (final (index, finding) in examination.interpretation.indexed) {
      await _db
          .into(_db.interpretationFindings)
          .insert(
            InterpretationFindingsCompanion.insert(
              id: finding.id,
              examinationId: examination.id,
              finding: finding.finding,
              category: finding.category,
              significance: finding.significance,
              linkedSignId: Value(finding.linkedSignId),
              sortOrder: index,
            ),
          );
    }
  }

  Future<void> _replaceClinicalSign(
    ClinicalSignDto sign, {
    required Set<String> validExamIds,
  }) async {
    await _db
        .into(_db.clinicalSigns)
        .insertOnConflictUpdate(
          ClinicalSignsCompanion.insert(
            id: sign.id,
            systemId: sign.systemId,
            name: sign.name,
            definition: sign.definition,
            howToIdentify: sign.howToIdentify,
            examinationTechnique: sign.examinationTechnique,
            normalVsAbnormal: Value(sign.normalVsAbnormal),
            clinicalSignificance: sign.clinicalSignificance,
            commonAssociations: sign.commonAssociations,
            reviewStatus: sign.reviewStatus,
            sortOrder: sign.sortOrder,
          ),
        );

    await (_db.delete(
      _db.clinicalSignExaminationLinks,
    )..where((row) => row.signId.equals(sign.id))).go();
    await (_db.delete(
      _db.mediaAssets,
    )..where((row) => row.signId.equals(sign.id))).go();

    for (final examId in sign.linkedExaminationIds) {
      if (!validExamIds.contains(examId)) continue;
      await _db
          .into(_db.clinicalSignExaminationLinks)
          .insertOnConflictUpdate(
            ClinicalSignExaminationLinksCompanion.insert(
              signId: sign.id,
              examinationId: examId,
            ),
          );
    }

    for (final (index, media) in sign.media.indexed) {
      await _db
          .into(_db.mediaAssets)
          .insertOnConflictUpdate(
            MediaAssetsCompanion.insert(
              id: media.id,
              signId: Value(sign.id),
              type: media.type,
              title: media.title,
              caption: media.caption,
              assetPath: Value(media.assetPath),
              remoteUrl: Value(media.remoteUrl),
              isPlaceholder: Value(media.isPlaceholder),
              guideSteps: Value(media.guideSteps),
              sortOrder: index,
            ),
          );
    }
  }
}
