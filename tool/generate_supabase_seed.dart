// Generates `supabase/seed.sql` from the per-system JSON bundles in
// `assets/content/`. Run from the project root:
//   dart run tool/generate_supabase_seed.dart
import 'dart:convert';
import 'dart:io';

const _bundleFiles = [
  'assets/content/cardiovascular.json',
  'assets/content/respiratory.json',
  'assets/content/abdominal.json',
  'assets/content/neurological.json',
  'assets/content/musculoskeletal.json',
  'assets/content/endocrine.json',
];

void main() {
  final buffer = StringBuffer()
    ..writeln('-- Auto-generated from assets/content/*.json.')
    ..writeln('-- Re-run: dart run tool/generate_supabase_seed.dart')
    ..writeln();

  for (final path in _bundleFiles) {
    final raw = File(path).readAsStringSync();
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final id = json['id'] as String;
    final version = json['version'] as int;
    final systems = (json['systems'] as List).cast<Map<String, dynamic>>();
    final systemId = systems.first['id'] as String;
    final compactJson = jsonEncode(json);

    buffer.writeln(
      'insert into public.content_bundles (id, system_id, version, review_status, payload)',
    );
    buffer.writeln(
      "values ('$id', '$systemId', $version, 'pendingClinicalReview', \$bundle\$$compactJson\$bundle\$::jsonb)",
    );
    buffer.writeln('on conflict (id) do update set');
    buffer.writeln('  version = excluded.version,');
    buffer.writeln('  payload = excluded.payload,');
    buffer.writeln('  updated_at = now();');
    buffer.writeln();
  }

  File('supabase/seed.sql').writeAsStringSync(buffer.toString());
  stdout.writeln('Generated supabase/seed.sql from ${_bundleFiles.length} bundles.');
}
