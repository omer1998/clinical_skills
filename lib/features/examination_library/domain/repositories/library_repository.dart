import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/clinical_system.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/examination_query.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/examination_summary.dart';

abstract interface class LibraryRepository {
  Future<Result<List<ClinicalSystem>>> getClinicalSystems();

  Future<Result<ClinicalSystem>> getClinicalSystem(String systemId);

  Future<Result<List<ExaminationSummary>>> getSystemExaminations(
    String systemId,
  );

  Future<Result<List<ExaminationSummary>>> searchExaminations(
    ExaminationQuery query,
  );
}
