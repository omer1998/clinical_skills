/// Runtime configuration for the Jaspr Staff Dashboard's Supabase backend.
///
/// Override the local development defaults at build/run time using
/// `--dart-define`:
/// ```
/// jaspr build \
///   --dart-define=SUPABASE_URL=https://<project>.supabase.co \
///   --dart-define=SUPABASE_ANON_KEY=<publishable-key>
/// ```
abstract final class SupabaseConfig {
  static const String url = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'http://127.0.0.1:54321',
  );

  static const String anonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: 'sb_publishable_ACJWlzQHlZjBrEguHvfOxg_3BJgxAaH',
  );

  static const String mediaBucket = 'clinical-media';

  static bool get isConfigured => url.isNotEmpty && anonKey.isNotEmpty;
}
