import 'package:freezed_annotation/freezed_annotation.dart';

part 'examination_query.freezed.dart';

/// Which kind of examination a library search should include.
enum ExaminationScope { all, ready, comprehensive, focused }

@freezed
abstract class ExaminationQuery with _$ExaminationQuery {
  const ExaminationQuery._();

  const factory ExaminationQuery({
    @Default('') String text,
    @Default(ExaminationScope.all) ExaminationScope scope,
  }) = _ExaminationQuery;

  String get normalizedText => text.trim();

  /// A query is active when it narrows the library in any way.
  bool get isActive =>
      normalizedText.isNotEmpty || scope != ExaminationScope.all;
}
