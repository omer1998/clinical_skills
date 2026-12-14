import 'package:clinical_examination/core/content/models/media_item.dart';
import 'package:clinical_examination/core/database/app_database.dart';
import 'package:clinical_examination/core/errors/exceptions.dart';
import 'package:clinical_examination/features/clinical_signs/domain/entities/clinical_sign.dart';
import 'package:drift/drift.dart';

class ClinicalSignsLocalDatasource {
  const ClinicalSignsLocalDatasource(this._db);

  final AppDatabase _db;

  Future<List<ClinicalSignSummary>> fetchSigns({
    String searchQuery = '',
    String? systemId,
  }) async {
    final systems = await _db.select(_db.clinicalSystems).get();
    final systemNames = {for (final s in systems) s.id: s.name};

    final query = _db.select(_db.clinicalSigns)
      ..orderBy([(row) => OrderingTerm.asc(row.sortOrder)]);
    if (systemId != null) {
      query.where((row) => row.systemId.equals(systemId));
    }

    final rows = await query.get();
    final needle = searchQuery.trim().toLowerCase();

    return rows.where((row) {
      if (needle.isEmpty) return true;
      final systemName = (systemNames[row.systemId] ?? '').toLowerCase();
      return row.name.toLowerCase().contains(needle) ||
          row.definition.toLowerCase().contains(needle) ||
          systemName.contains(needle);
    }).map(
      (row) => ClinicalSignSummary(
        id: row.id,
        systemId: row.systemId,
        systemName: systemNames[row.systemId] ?? '',
        name: row.name,
        definition: row.definition,
        reviewStatus: row.reviewStatus,
      ),
    ).toList();
  }

  Future<ClinicalSignDetail> fetchSignDetail(String signId) async {
    final row = await (_db.select(_db.clinicalSigns)
          ..where((sign) => sign.id.equals(signId)))
        .getSingleOrNull();
    if (row == null) {
      throw NotFoundException('Clinical sign "$signId" was not found.');
    }

    final systems = await _db.select(_db.clinicalSystems).get();
    final systemNames = {for (final s in systems) s.id: s.name};

    final links = await (_db.select(_db.clinicalSignExaminationLinks)
          ..where((link) => link.signId.equals(signId)))
        .get();
    final linkedExamIds = links.map((l) => l.examinationId).toList();

    final linkedExams = linkedExamIds.isEmpty
        ? const <ExaminationRow>[]
        : await (_db.select(_db.examinations)
              ..where((exam) => exam.id.isIn(linkedExamIds))
              ..orderBy([(exam) => OrderingTerm.asc(exam.sortOrder)]))
            .get();

    final mediaRows = await (_db.select(_db.mediaAssets)
          ..where((media) => media.signId.equals(signId))
          ..orderBy([(media) => OrderingTerm.asc(media.sortOrder)]))
        .get();

    return ClinicalSignDetail(
      id: row.id,
      systemId: row.systemId,
      systemName: systemNames[row.systemId] ?? '',
      name: row.name,
      definition: row.definition,
      howToIdentify: row.howToIdentify,
      examinationTechnique: row.examinationTechnique,
      normalVsAbnormal: row.normalVsAbnormal,
      clinicalSignificance: row.clinicalSignificance,
      commonAssociations: row.commonAssociations,
      linkedExaminations: linkedExams
          .map(
            (exam) => LinkedExaminationRef(
              id: exam.id,
              title: exam.title,
              systemName: systemNames[exam.systemId] ?? '',
            ),
          )
          .toList(),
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
      reviewStatus: row.reviewStatus,
    );
  }
}
