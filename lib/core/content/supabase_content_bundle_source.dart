import 'package:clinical_examination/core/content/models/content_bundle_dto.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Lightweight version metadata for a remote content bundle (no payload).
class RemoteBundleManifestEntry {
  const RemoteBundleManifestEntry({
    required this.id,
    required this.version,
  });

  final String id;
  final int version;
}

/// Remote source supporting 2-step manifest sync: fetch tiny `(id, version)`
/// metadata first, then download full payloads only for outdated bundles.
abstract interface class RemoteContentBundleSource {
  Future<List<RemoteBundleManifestEntry>> fetchManifest();

  Future<List<ContentBundleDto>> fetchBundlesByIds(List<String> ids);
}

/// Fetches versioned content bundles from Supabase `public.content_bundles`
/// using 2-step selective sync to minimize egress bandwidth.
class SupabaseContentBundleSource implements RemoteContentBundleSource {
  const SupabaseContentBundleSource(this._client);

  final SupabaseClient _client;

  @override
  Future<List<RemoteBundleManifestEntry>> fetchManifest() async {
    final rows = await _client.from('content_bundles').select('id, version');
    return (rows as List<dynamic>)
        .cast<Map<String, dynamic>>()
        .map(
          (row) => RemoteBundleManifestEntry(
            id: row['id'] as String,
            version: (row['version'] as num).toInt(),
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<List<ContentBundleDto>> fetchBundlesByIds(List<String> ids) async {
    if (ids.isEmpty) return const [];

    final rows = await _client
        .from('content_bundles')
        .select('id, version, payload')
        .inFilter('id', ids);

    final bundles = <ContentBundleDto>[];
    for (final row in (rows as List<dynamic>).cast<Map<String, dynamic>>()) {
      final payload = Map<String, dynamic>.from(
        row['payload'] as Map<String, dynamic>,
      );
      // Ensure the authoritative table id & version win over stale payload metadata.
      payload['id'] = row['id'];
      payload['version'] = row['version'];
      bundles.add(ContentBundleDto.fromJson(payload));
    }
    return bundles;
  }
}
