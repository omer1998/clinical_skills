import 'dart:convert';

import 'package:clinical_examination/core/content/models/step_abnormality.dart';
import 'package:drift/drift.dart';

/// Drift [TypeConverter] storing `List<StepAbnormality>` as JSON text.
class StepAbnormalityListConverter
    extends TypeConverter<List<StepAbnormality>, String> {
  const StepAbnormalityListConverter();

  static const _itemConverter = StepAbnormalityJsonConverter();

  @override
  List<StepAbnormality> fromSql(String fromDb) {
    final decoded = jsonDecode(fromDb) as List<dynamic>;
    return decoded
        .map((item) => _itemConverter.fromJson(item as Object))
        .toList();
  }

  @override
  String toSql(List<StepAbnormality> value) =>
      jsonEncode(value.map((item) => item.toJson()).toList());
}
