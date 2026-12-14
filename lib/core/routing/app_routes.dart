/// Route paths and helpers shared across features.
abstract final class AppRoutes {
  static const String home = '/home';
  static const String library = '/library';
  static const String clinicalSigns = '/library/signs';
  static const String practice = '/practice';
  static const String progress = '/progress';
  static const String profile = '/profile';
  static const String signIn = '/sign-in';

  static const String systemDetailPattern = '/library/system/:systemId';
  static const String clinicalSignDetailPattern = '/library/signs/:signId';
  static const String examinationDetailPattern = '/examination/:examinationId';
  static const String stepDetailPattern =
      '/examination/:examinationId/step/:stepId';

  static String systemDetail(String systemId) => '/library/system/$systemId';

  static String clinicalSignDetail(String signId) => '/library/signs/$signId';

  static String examinationDetail(String examinationId) =>
      '/examination/$examinationId';

  static String stepDetail(String examinationId, String stepId) =>
      '/examination/$examinationId/step/$stepId';
}
