import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:supabase/supabase.dart';

import '../config/supabase_config.dart';
import '../models/clinical_models.dart';
import '../models/media_collector.dart';

class StaffUser {
  const StaffUser({
    required this.id,
    required this.email,
    required this.displayName,
    required this.role,
  });

  final String id;
  final String email;
  final String displayName;
  final String role;
}

/// Manages Staff authentication, Supabase `content_bundles` CRUD, and
/// `clinical-media` Storage uploads for the Jaspr Staff Dashboard.
class SupabaseStaffService {
  SupabaseStaffService._();

  static final SupabaseStaffService instance = SupabaseStaffService._();

  static const _fallbackBundleFiles = [
    'cardiovascular',
    'respiratory',
    'abdominal',
    'neurological',
    'musculoskeletal',
    'endocrine',
  ];

  SupabaseClient? _client;
  StaffUser? currentUser;
  bool isOfflinePreview = false;
  final List<ClinicalBundle> bundles = [];
  final List<void Function()> _listeners = [];

  bool get isAuthenticated => currentUser != null || isOfflinePreview;
  bool get isConnectedToSupabase => _client != null && currentUser != null;

  void addListener(void Function() listener) => _listeners.add(listener);
  void removeListener(void Function() listener) => _listeners.remove(listener);
  void notify() {
    for (final l in [..._listeners]) {
      l();
    }
  }

  /// Signs in a staff/admin user against Supabase and verifies their role in
  /// `public.user_profiles`. Returns an error message or `null` on success.
  Future<String?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      if (!SupabaseConfig.isConfigured) {
        return 'Supabase is not configured. Check SUPABASE_URL and SUPABASE_ANON_KEY.';
      }
      final trimmedEmail = email.trim();
      if (trimmedEmail.isEmpty || password.isEmpty) {
        return 'Enter your staff email and password.';
      }

      final client = SupabaseClient(SupabaseConfig.url, SupabaseConfig.anonKey);
      final response = await client.auth.signInWithPassword(
        email: trimmedEmail,
        password: password,
      );
      final authUser = response.user;
      if (authUser == null) {
        return 'Sign in failed: no user session returned.';
      }

      final profile = await client
          .from('user_profiles')
          .select('email, display_name, role')
          .eq('id', authUser.id)
          .maybeSingle();

      final role = (profile?['role'] as String?) ?? 'student';
      if (role != 'staff' && role != 'admin') {
        await client.auth.signOut();
        return 'Access denied: your account role is "$role". Staff or admin privileges are required.';
      }

      _client = client;
      isOfflinePreview = false;
      currentUser = StaffUser(
        id: authUser.id,
        email: (profile?['email'] as String?) ?? authUser.email ?? '',
        displayName:
            (profile?['display_name'] as String?) ?? email.split('@').first,
        role: role,
      );

      await loadBundles();
      notify();
      return null;
    } on AuthException catch (e) {
      return e.message;
    } catch (e) {
      return 'Could not connect to Supabase: $e';
    }
  }

  /// Opens the dashboard against the local `/content/*.json` files without a
  /// running Supabase instance (for local editing + JSON export).
  Future<void> enterOfflinePreview() async {
    _client = null;
    currentUser = null;
    isOfflinePreview = true;
    await loadBundles();
    notify();
  }

  Future<void> signOut() async {
    try {
      await _client?.auth.signOut();
    } catch (_) {}
    _client = null;
    currentUser = null;
    isOfflinePreview = false;
    bundles.clear();
    notify();
  }

  Future<void> loadBundles() async {
    bundles.clear();
    final client = _client;
    if (client != null) {
      final rows = await client
          .from('content_bundles')
          .select('id, version, payload');
      for (final row in (rows as List).cast<Map<String, dynamic>>()) {
        final payload = Map<String, dynamic>.from(
          row['payload'] as Map<String, dynamic>,
        );
        payload['id'] = row['id'];
        payload['version'] = row['version'];
        bundles.add(ClinicalBundle.fromJson(payload));
      }
    } else {
      final responses = await Future.wait(
        _fallbackBundleFiles.map(
          (name) => http.get(Uri.parse('/content/$name.json')),
        ),
      );
      for (final res in responses) {
        if (res.statusCode == 200) {
          final json =
              jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
          bundles.add(ClinicalBundle.fromJson(json));
        }
      }
    }
    bundles.sort((a, b) {
      final aOrder = a.systems.isEmpty ? 0 : a.systems.first.sortOrder;
      final bOrder = b.systems.isEmpty ? 0 : b.systems.first.sortOrder;
      return aOrder.compareTo(bOrder);
    });
    notify();
  }

  /// Publishes a bundle to Supabase `public.content_bundles` (incrementing its
  /// version) so all student apps automatically sync it on next launch.
  Future<String?> publishBundle(ClinicalBundle bundle) async {
    bundle.version++;
    final client = _client;
    if (client == null) {
      notify();
      return null;
    }

    try {
      final systemId = bundle.systems.first.id;
      await client.from('content_bundles').upsert({
        'id': bundle.id,
        'system_id': systemId,
        'version': bundle.version,
        'payload': bundle.toJson(),
        'updated_at': DateTime.now().toUtc().toIso8601String(),
        'updated_by': currentUser?.id,
      });
      notify();
      return null;
    } catch (e) {
      bundle.version--;
      notify();
      return 'Publish failed: $e';
    }
  }

  /// Deletes a bundle's Storage media first (strictly), then removes the
  /// bundle from Supabase `public.content_bundles` and local state.
  Future<String?> deleteBundle(ClinicalBundle bundle) async {
    final media = MediaCollector.fromBundle(bundle);
    final mediaError = await deleteMediaItems(media);
    if (mediaError != null) return mediaError;

    final client = _client;
    if (client != null) {
      try {
        await client.from('content_bundles').delete().eq('id', bundle.id);
      } catch (e) {
        return 'Delete failed: $e';
      }
    }
    bundles.remove(bundle);
    notify();
    return null;
  }

  /// Extracts the bucket-relative Storage path from a Supabase public URL
  /// for `SupabaseConfig.mediaBucket`, or returns `null` for external URLs
  /// (e.g. YouTube) and placeholders.
  String? extractStoragePath(String? remoteUrl) {
    if (remoteUrl == null || remoteUrl.trim().isEmpty) return null;
    final uri = Uri.tryParse(remoteUrl.trim());
    if (uri == null) return null;

    final marker = '/storage/v1/object/public/${SupabaseConfig.mediaBucket}/';
    final idx = uri.path.indexOf(marker);
    if (idx == -1) return null;

    final rawPath = uri.path.substring(idx + marker.length);
    if (rawPath.isEmpty) return null;
    return Uri.decodeComponent(rawPath);
  }

  /// Strictly deletes all Supabase Storage files referenced by [items] (unless
  /// still referenced by another media item outside [items]).
  ///
  /// Returns `null` on success, or an error message if Supabase Storage did
  /// not confirm deletion of every targeted file.
  Future<String?> deleteMediaItems(List<ClinicalMedia> items) async {
    if (items.isEmpty) return null;

    final deletingSet = items.toSet();
    final stillReferencedPaths = _collectReferencedStoragePaths(
      excluding: deletingSet,
    );

    final pathsToDelete = <String>{};
    for (final item in items) {
      final path = extractStoragePath(item.remoteUrl);
      if (path != null && !stillReferencedPaths.contains(path)) {
        pathsToDelete.add(path);
      }
    }
    if (pathsToDelete.isEmpty) return null;

    final client = _client;
    if (client == null) {
      return 'Sign in with Supabase to delete uploaded media from Storage.';
    }

    try {
      final pathList = pathsToDelete.toList(growable: false);
      final removed = await client.storage
          .from(SupabaseConfig.mediaBucket)
          .remove(pathList);

      final removedNames = removed.map((file) => file.name).toSet();
      final unconfirmed = pathList
          .where((path) => !removedNames.contains(path))
          .toList(growable: false);

      // If Supabase didn't return a path in `removed`, verify whether the file
      // is already absent (400/404) vs. still present (200, e.g. RLS blocked).
      final stillPresent = <String>[];
      for (final path in unconfirmed) {
        final publicUrl =
            client.storage.from(SupabaseConfig.mediaBucket).getPublicUrl(path);
        final res = await http.head(Uri.parse(publicUrl));
        if (res.statusCode == 200) {
          stillPresent.add(path);
        }
      }

      if (stillPresent.isNotEmpty) {
        return 'Storage deletion failed — file(s) still exist in Storage: '
            '${stillPresent.join(', ')}. Check staff delete permissions.';
      }
      return null;
    } catch (e) {
      return 'Failed to delete media from Supabase Storage: $e';
    }
  }

  Set<String> _collectReferencedStoragePaths({
    required Set<ClinicalMedia> excluding,
  }) {
    final referenced = <String>{};
    for (final bundle in bundles) {
      for (final media in MediaCollector.fromBundle(bundle)) {
        if (excluding.contains(media)) continue;
        final path = extractStoragePath(media.remoteUrl);
        if (path != null) referenced.add(path);
      }
    }
    return referenced;
  }

  /// Uploads an image or video directly to Supabase Storage (`clinical-media`).
  Future<({String? url, String? error})> uploadMedia({
    required String folder,
    required String fileName,
    required Uint8List bytes,
  }) async {
    final client = _client;
    if (client == null) {
      return (
        url: null,
        error: 'Sign in with Supabase to upload files to Storage.',
      );
    }

    try {
      final safeName = fileName.replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_');
      final path = '$folder/${DateTime.now().millisecondsSinceEpoch}_$safeName';
      await client.storage.from(SupabaseConfig.mediaBucket).uploadBinary(
            path,
            bytes,
            fileOptions: FileOptions(
              upsert: true,
              contentType: _inferContentType(safeName),
            ),
          );
      final publicUrl =
          client.storage.from(SupabaseConfig.mediaBucket).getPublicUrl(path);
      return (url: publicUrl, error: null);
    } catch (e) {
      return (url: null, error: 'Upload failed: $e');
    }
  }

  String _inferContentType(String fileName) {
    final lower = fileName.toLowerCase();
    if (lower.endsWith('.svg')) return 'image/svg+xml';
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.webp')) return 'image/webp';
    if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) return 'image/jpeg';
    if (lower.endsWith('.mp4')) return 'video/mp4';
    return 'application/octet-stream';
  }
}
