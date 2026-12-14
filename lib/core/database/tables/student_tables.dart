import 'package:drift/drift.dart';

// Student-owned data. These tables intentionally have no foreign keys to the
// content tables: content updates must never cascade into or be blocked by a
// student's progress history.

@DataClassName('ExaminationVisitRow')
class ExaminationVisits extends Table {
  TextColumn get examinationId => text()();
  DateTimeColumn get firstOpenedAt => dateTime()();
  DateTimeColumn get lastOpenedAt => dateTime()();
  IntColumn get openCount => integer().withDefault(const Constant(1))();

  @override
  Set<Column> get primaryKey => {examinationId};
}

@DataClassName('StepCompletionRow')
class StepCompletions extends Table {
  TextColumn get stepId => text()();
  TextColumn get examinationId => text()();
  DateTimeColumn get completedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {stepId};
}

/// Simple key/value store for user preferences.
@DataClassName('AppSettingRow')
class AppSettings extends Table {
  TextColumn get settingKey => text()();
  TextColumn get settingValue => text()();

  @override
  Set<Column> get primaryKey => {settingKey};
}
