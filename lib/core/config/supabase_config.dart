/// Runtime configuration for optional Supabase integration.
///
/// Pass values via `--dart-define`:
/// ```
/// flutter run -d chrome \
///   --dart-define=SUPABASE_URL=https://thystkoilyitmstdozja.supabase.co \
///   --dart-define=SUPABASE_ANON_KEY=sb_publishable_DfhDPLXnWm3PSZuFRvkhgg_0iYL2zFu
/// ```
/// When `SUPABASE_ANON_KEY` is empty, the app runs in pure offline mode without
/// attempting any network connection.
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
