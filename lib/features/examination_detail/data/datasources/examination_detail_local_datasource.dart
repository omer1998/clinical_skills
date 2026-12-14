import 'package:clinical_examination/core/database/app_database.dart';
import 'package:clinical_examination/core/errors/exceptions.dart';
import 'package:clinical_examination/features/examination_detail/domain/entities/examination_detail.dart';
import 'package:drift/drift.dart';

class ExaminationDetailLocalDatasource {
  const ExaminationDetailLocalDatasource(this._db);

  final AppDatabase _db;

  Future<ExaminationDetail> fetchExaminationDetail(String examinationId) async {
    final exam = await (_db.select(_db.examinations)
          ..where((row) => row.id.equals(examinationId)))
        .getSingleOrNull();
    if (exam == null) {
      throw NotFoundException('Examination "$examinationId" was not found.');
    }

    final system = await (_db.select(_db.clinicalSystems)
          ..where((row) => row.id.equals(exam.systemId)))
        .getSingleOrNull();

    final objectives = await (_db.select(_db.learningObjectives)
          ..where((row) => row.examinationId.equals(examinationId))
          ..orderBy([(row) => OrderingTerm.asc(row.sortOrder)]))
        .get();

    final findings = await (_db.select(_db.interpretationFindings)
          ..where((row) => row.examinationId.equals(examinationId))
          ..orderBy([(row) => OrderingTerm.asc(row.sortOrder)]))
        .get();

    final steps = await (_db.select(_db.examinationSteps)
          ..where((row) => row.examinationId.equals(examinationId)))
        .get();

    return ExaminationDetail(
      id: exam.id,
      systemId: exam.systemId,
      systemName: system?.name ?? '',
      title: exam.title,
      description: exam.description,
      clinicalPurpose: exam.clinicalPurpose,
      estimatedMinutes: exam.estimatedMinutes,
      difficulty: exam.difficulty,
      isFocused: exam.isFocused,
      reviewStatus: exam.reviewStatus,
      equipment: exam.equipment,
      learningObjectives: objectives.map((row) => row.objective).toList(),
      interpretationFindings: findings
          .map(
            (row) => InterpretationFinding(
              id: row.id,
              finding: row.finding,
              category: row.category,
              significance: row.significance,
              linkedSignId: row.linkedSignId,
            ),
          )
          .toList(),
      completionSteps: exam.completionSteps,
      stepCount: steps.length,
    );
  }
}
