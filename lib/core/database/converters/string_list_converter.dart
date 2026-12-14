import 'dart:convert';

import 'package:drift/drift.dart';

/// Stores short ordered lists of text (e.g. common mistakes) as JSON.
class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();

  @override
  List<String> fromSql(String fromDb) =>
      (jsonDecode(fromDb) as List<dynamic>).cast<String>();

  @override
  String toSql(List<String> value) => jsonEncode(value);
}
