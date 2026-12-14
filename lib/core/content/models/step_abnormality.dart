import 'package:freezed_annotation/freezed_annotation.dart';

part 'step_abnormality.freezed.dart';
part 'step_abnormality.g.dart';

/// Structured abnormal finding attached to an examination step.
///
/// Backward-compatible with plain string entries in JSON bundles so authors
/// can start with a short label and enrich with `features`, `significance`,
/// and `linkedSignId` over time.
@freezed
abstract class StepAbnormality with _$StepAbnormality {
  const StepAbnormality._();

  const factory StepAbnormality({
    required String title,
    String? features,
    String? significance,
    String? linkedSignId,
  }) = _StepAbnormality;

  factory StepAbnormality.fromJson(Map<String, dynamic> json) =>
      _$StepAbnormalityFromJson(json);

  bool get hasDetails =>
      features != null || significance != null || linkedSignId != null;
}

/// Parses a JSON array whose items may be either plain strings or
/// [StepAbnormality] objects.
class StepAbnormalityJsonConverter
    implements JsonConverter<StepAbnormality, Object> {
  const StepAbnormalityJsonConverter();

  @override
  StepAbnormality fromJson(Object json) {
    if (json is String) {
      return StepAbnormality(title: json);
    }
    if (json is Map<String, dynamic>) {
      return StepAbnormality.fromJson(json);
    }
    throw FormatException('Invalid StepAbnormality entry: $json');
  }

  @override
  Object toJson(StepAbnormality object) => object.toJson();
}
