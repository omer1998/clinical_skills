import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/system_catalogue.dart';
import 'package:clinical_examination/features/examination_library/domain/repositories/library_repository.dart';

/// Loads a clinical system together with its comprehensive and focused
/// examinations.
class GetSystemCatalogue {
  const GetSystemCatalogue(this._repository);

  final LibraryRepository _repository;

  Future<Result<SystemCatalogue>> call(String systemId) async {
    final systemResult = await _repository.getClinicalSystem(systemId);
    return switch (systemResult) {
      Failed(:final failure) => Failed<SystemCatalogue>(failure),
      Success(value: final system) => (await _repository.getSystemExaminations(
          systemId,
        ))
            .fold(
          onSuccess: (examinations) => Success(
            SystemCatalogue(
              system: system,
              comprehensiveExaminations:
                  examinations.where((exam) => !exam.isFocused).toList(),
              focusedExaminations:
                  examinations.where((exam) => exam.isFocused).toList(),
            ),
          ),
          onFailure: (failure) => Failed<SystemCatalogue>(failure),
        ),
    };
  }
}
