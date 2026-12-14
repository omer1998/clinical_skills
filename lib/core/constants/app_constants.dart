/// Application-wide constants that are not part of the design system.
abstract final class AppConstants {
  static const String appName = 'Clinical Skills';
  static const String appVersion = '1.0.0';
  static const String databaseName = 'clinical_skills';

  /// Per-system offline content bundles shipped with the app.
  ///
  /// Adding a new clinical system only requires adding its JSON file under
  /// `assets/content/` and listing it here.
  static const List<String> bundledContentAssets = [
    'assets/content/cardiovascular.json',
    'assets/content/respiratory.json',
    'assets/content/abdominal.json',
    'assets/content/neurological.json',
    'assets/content/musculoskeletal.json',
    'assets/content/endocrine.json',
  ];

  /// Examinations opened longer ago than this are suggested for revision.
  static const Duration revisionInterval = Duration(days: 3);

  static const int recentExaminationLimit = 10;
}
