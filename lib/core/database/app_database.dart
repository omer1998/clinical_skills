import 'package:clinical_examination/core/constants/app_constants.dart';
import 'package:clinical_examination/core/content/content_enums.dart';
import 'package:clinical_examination/core/content/models/step_abnormality.dart';
import 'package:clinical_examination/core/database/converters/step_abnormality_list_converter.dart';
import 'package:clinical_examination/core/database/converters/string_list_converter.dart';
import 'package:clinical_examination/core/database/tables/content_tables.dart';
import 'package:clinical_examination/core/database/tables/student_tables.dart';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/foundation.dart';

part 'app_database.g.dart';

/// Local-first SQLite database: the single source of truth for every screen.
@DriftDatabase(
  tables: [
    ClinicalSystems,
    Examinations,
    LearningObjectives,
    ExaminationSections,
    ExaminationSteps,
    ClinicalSigns,
    ClinicalSignExaminationLinks,
    MediaAssets,
    InterpretationFindings,
    ContentBundles,
    ExaminationVisits,
    StepCompletions,
    AppSettings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// Opens the on-device database file (SQLite on mobile/desktop, WASM +
  /// OPFS / IndexedDB on Flutter Web).
  factory AppDatabase.open() => AppDatabase(
        driftDatabase(
          name: AppConstants.databaseName,
          web: DriftWebOptions(
            sqlite3Wasm: Uri.parse('sqlite3.wasm'),
            driftWorker: Uri.parse('drift_worker.js'),
            onResult: (result) {
              if (result.missingFeatures.isNotEmpty) {
                debugPrint(
                  'Drift Web using ${result.chosenImplementation}; '
                  'missing browser features: ${result.missingFeatures}',
                );
              }
            },
          ),
        ),
      );

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => migrator.createAll(),
    onUpgrade: (migrator, from, to) async {
      if (from < 4) {
        // Content tables are rebuilt cleanly from bundled assets; student
        // tables (examination_visits, step_completions, app_settings) are
        // preserved untouched.
        await customStatement('PRAGMA foreign_keys = OFF');
        for (final table in <TableInfo<Table, dynamic>>[
          mediaAssets,
          interpretationFindings,
          clinicalSignExaminationLinks,
          clinicalSigns,
          examinationSteps,
          examinationSections,
          learningObjectives,
          examinations,
          clinicalSystems,
          contentBundles,
        ]) {
          await migrator.deleteTable(table.actualTableName);
          await migrator.createTable(table);
        }
        await customStatement('PRAGMA foreign_keys = ON');
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
