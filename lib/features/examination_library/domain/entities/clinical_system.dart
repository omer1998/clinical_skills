import 'package:freezed_annotation/freezed_annotation.dart';

part 'clinical_system.freezed.dart';

@freezed
abstract class ClinicalSystem with _$ClinicalSystem {
  const factory ClinicalSystem({
    required String id,
    required String name,
    required String summary,
    required String iconKey,
    required int examinationCount,
    DateTime? lastUpdatedAt,
  }) = _ClinicalSystem;
}
