/// Application-wide constants that are not part of the design system.
abstract final class AppConstants {
  static const String appName = 'Clinical Skills';
  static const String appVersion = '1.0.0';
  static const String databaseName = 'clinical_skills';

  /// Examinations opened longer ago than this are suggested for revision.
  static const Duration revisionInterval = Duration(days: 3);

  static const int recentExaminationLimit = 10;
}
