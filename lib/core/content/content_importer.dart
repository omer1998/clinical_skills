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
/// * All inserts are batched to avoid blocking the Drift Web Worker with
///   hundreds of sequential `postMessage` round-trips.
class ContentImporter {
  const ContentImporter(this._db);

  final AppDatabase _db;

  Future<void> importBundle(ContentBundleDto bundle) {
    return _db.transaction(() async {
      await _db.batch((batch) {
        for (final system in bundle.systems) {
          batch.insert(
            _db.clinicalSystems,
            ClinicalSystemsCompanion.insert(
              id: system.id,
              name: system.name,
              summary: system.summary,
              iconKey: system.iconKey,
              sortOrder: system.sortOrder,
            ),
            mode: InsertMode.insertOrReplace,
          );
        }
      });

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
      await _replaceClinicalSigns(
        bundle.clinicalSigns,
        validExamIds: validExamIds,
      );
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
    final existing = await (_db.select(_db.examinations)
          ..where((row) => row.systemId.isIn(systemIds)))
        .get();
    final staleIds = existing
        .where((row) => !keepExaminationIds.contains(row.id))
        .map((row) => row.id)
        .toList();
    if (staleIds.isEmpty) return;

    await _db.batch((batch) {
      batch.deleteWhere(
        _db.mediaAssets,
        (row) => row.examinationId.isIn(staleIds),
      );
      batch.deleteWhere(
        _db.examinationSteps,
        (row) => row.examinationId.isIn(staleIds),
      );
      batch.deleteWhere(
        _db.examinationSections,
        (row) => row.examinationId.isIn(staleIds),
      );
      batch.deleteWhere(
        _db.learningObjectives,
        (row) => row.examinationId.isIn(staleIds),
      );
      batch.deleteWhere(
        _db.interpretationFindings,
        (row) => row.examinationId.isIn(staleIds),
      );
      batch.deleteWhere(
        _db.clinicalSignExaminationLinks,
        (link) => link.examinationId.isIn(staleIds),
      );
      batch.deleteWhere(_db.examinations, (exam) => exam.id.isIn(staleIds));
    });
  }

  Future<void> _pruneRemovedClinicalSigns({
    required Set<String> systemIds,
    required Set<String> keepSignIds,
  }) async {
    final existing = await (_db.select(_db.clinicalSigns)
          ..where((row) => row.systemId.isIn(systemIds)))
        .get();
    final staleIds = existing
        .where((row) => !keepSignIds.contains(row.id))
        .map((row) => row.id)
        .toList();
    if (staleIds.isEmpty) return;

    await _db.batch((batch) {
      batch.deleteWhere(
        _db.clinicalSignExaminationLinks,
        (link) => link.signId.isIn(staleIds),
      );
      batch.deleteWhere(
        _db.mediaAssets,
        (media) => media.signId.isIn(staleIds),
      );
      batch.deleteWhere(_db.clinicalSigns, (sign) => sign.id.isIn(staleIds));
    });
  }

  Future<void> _replaceExamination(ExaminationDto examination) async {
    final objectiveRows = <LearningObjectivesCompanion>[
      for (final (index, objective) in examination.objectives.indexed)
        LearningObjectivesCompanion.insert(
          id: objective.id,
          examinationId: examination.id,
          objective: objective.text,
          sortOrder: index,
        ),
    ];

    final sectionRows = <ExaminationSectionsCompanion>[];
    final stepRows = <ExaminationStepsCompanion>[];
    final mediaRows = <MediaAssetsCompanion>[];
    var sequenceIndex = 0;

    void collectSection(
      ExaminationSectionDto section, {
      required String? parentSectionId,
      required int sortOrder,
      required String? inheritedPatient,
      required String? inheritedExaminer,
    }) {
      final sectionPatient = section.patientPositioning ?? inheritedPatient;
      final sectionExaminer = section.examinerPositioning ?? inheritedExaminer;

      sectionRows.add(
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
        stepRows.add(
          ExaminationStepsCompanion.insert(
            id: step.id,
            examinationId: examination.id,
            sectionId: section.id,
            sequenceIndex: sequenceIndex++,
            title: step.title,
            cue: step.cue,
            technique: step.technique,
            techniqueSteps: Value(step.techniqueSteps),
            patientPositioning: Value(
              step.patientPositioning ?? sectionPatient,
            ),
            examinerPositioning: Value(
              step.examinerPositioning ?? sectionExaminer,
            ),
            rationale: Value(step.rationale),
            normal: Value(step.normal),
            abnormal: step.abnormal,
            mistakes: step.mistakes,
          ),
        );
        for (final (index, media) in step.media.indexed) {
          mediaRows.add(
            MediaAssetsCompanion.insert(
              id: media.id,
              examinationId: Value(examination.id),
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

      for (final (index, subsection) in section.subsections.indexed) {
        collectSection(
          subsection,
          parentSectionId: section.id,
          sortOrder: index,
          inheritedPatient: sectionPatient,
          inheritedExaminer: sectionExaminer,
        );
      }
    }

    for (final (index, section) in examination.sections.indexed) {
      collectSection(
        section,
        parentSectionId: null,
        sortOrder: index,
        inheritedPatient: null,
        inheritedExaminer: null,
      );
    }

    final findingRows = <InterpretationFindingsCompanion>[
      for (final (index, finding) in examination.interpretation.indexed)
        InterpretationFindingsCompanion.insert(
          id: finding.id,
          examinationId: examination.id,
          finding: finding.finding,
          category: finding.category,
          significance: finding.significance,
          linkedSignId: Value(finding.linkedSignId),
          sortOrder: index,
        ),
    ];

    await _db.batch((batch) {
      batch.insert(
        _db.examinations,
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
        mode: InsertMode.insertOrReplace,
      );
      batch.deleteWhere(
        _db.mediaAssets,
        (row) => row.examinationId.equals(examination.id),
      );
      batch.deleteWhere(
        _db.examinationSteps,
        (row) => row.examinationId.equals(examination.id),
      );
      batch.deleteWhere(
        _db.examinationSections,
        (row) => row.examinationId.equals(examination.id),
      );
      batch.deleteWhere(
        _db.learningObjectives,
        (row) => row.examinationId.equals(examination.id),
      );
      batch.deleteWhere(
        _db.interpretationFindings,
        (row) => row.examinationId.equals(examination.id),
      );

      if (objectiveRows.isNotEmpty) {
        batch.insertAll(_db.learningObjectives, objectiveRows);
      }
      if (sectionRows.isNotEmpty) {
        batch.insertAll(_db.examinationSections, sectionRows);
      }
      if (stepRows.isNotEmpty) {
        batch.insertAll(_db.examinationSteps, stepRows);
      }
      if (mediaRows.isNotEmpty) {
        batch.insertAll(
          _db.mediaAssets,
          mediaRows,
          mode: InsertMode.insertOrReplace,
        );
      }
      if (findingRows.isNotEmpty) {
        batch.insertAll(_db.interpretationFindings, findingRows);
      }
    });
  }

  Future<void> _replaceClinicalSigns(
    List<ClinicalSignDto> signs, {
    required Set<String> validExamIds,
  }) async {
    if (signs.isEmpty) return;

    final signIds = signs.map((s) => s.id).toList();
    final signRows = <ClinicalSignsCompanion>[];
    final linkRows = <ClinicalSignExaminationLinksCompanion>[];
    final mediaRows = <MediaAssetsCompanion>[];

    for (final sign in signs) {
      signRows.add(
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
      for (final examId in sign.linkedExaminationIds) {
        if (!validExamIds.contains(examId)) continue;
        linkRows.add(
          ClinicalSignExaminationLinksCompanion.insert(
            signId: sign.id,
            examinationId: examId,
          ),
        );
      }
      for (final (index, media) in sign.media.indexed) {
        mediaRows.add(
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

    await _db.batch((batch) {
      batch.insertAll(
        _db.clinicalSigns,
        signRows,
        mode: InsertMode.insertOrReplace,
      );
      batch.deleteWhere(
        _db.clinicalSignExaminationLinks,
        (row) => row.signId.isIn(signIds),
      );
      batch.deleteWhere(
        _db.mediaAssets,
        (row) => row.signId.isIn(signIds),
      );
      if (linkRows.isNotEmpty) {
        batch.insertAll(
          _db.clinicalSignExaminationLinks,
          linkRows,
          mode: InsertMode.insertOrReplace,
        );
      }
      if (mediaRows.isNotEmpty) {
        batch.insertAll(
          _db.mediaAssets,
          mediaRows,
          mode: InsertMode.insertOrReplace,
        );
      }
    });
  }
}
