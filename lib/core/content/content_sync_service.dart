import 'dart:async';

import 'package:clinical_examination/core/content/content_bundle_registry.dart';
import 'package:clinical_examination/core/content/content_importer.dart';
import 'package:clinical_examination/core/content/supabase_content_bundle_source.dart';
import 'package:clinical_examination/core/errors/failure.dart';
import 'package:clinical_examination/core/errors/guard.dart';
import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/core/utils/app_clock.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Synchronises newer content bundles from Supabase into local Drift SQLite
/// using a 2-step manifest check (`id, version` first; `payload` only for
/// bundles whose remote version is newer than the local copy).
///
/// Offline-first guarantee: when Supabase is unconfigured or unreachable,
/// existing local content is never deleted or modified.
class ContentSyncService {
  ContentSyncService({
    required SupabaseClient? client,
    required this._importer,
    required this._registry,
    required this._clock,
    RemoteContentBundleSource? remoteSource,
  }) : _remoteSource = remoteSource ??
            (client != null ? SupabaseContentBundleSource(client) : null);

  final RemoteContentBundleSource? _remoteSource;
  final ContentImporter _importer;
  final ContentBundleRegistry _registry;
  final AppClock _clock;
  final StreamController<int> _contentUpdatedController =
      StreamController<int>.broadcast();

  bool get isEnabled => _remoteSource != null;

  /// Emits the number of updated bundles whenever a sync imports new content
  /// so active screens (Home, Library, Clinical Signs) can refresh in place.
  Stream<int> get onContentUpdated => _contentUpdatedController.stream;

  /// Pulls only remote bundles newer than the local installed version.
  /// Returns the number of bundles updated (0 when offline or up to date).
  Future<Result<int>> syncFromRemote() async {
    final source = _remoteSource;
    if (source == null) return const Success(0);

    var metadataRefreshed = false;

    final result = await guardLocal(
      () async {
        final manifest = await source.fetchManifest();
        final staleIds = <String>[];
        for (final entry in manifest) {
          final installedVersion = await _registry.installedVersion(entry.id);
          if (installedVersion == null || installedVersion < entry.version) {
            staleIds.add(entry.id);
          } else if (entry.updatedAt != null) {
            // Keep the authoritative Supabase `updated_at` even when the
            // version already matches the local bundled copy.
            final localAt = await _registry.installedAt(entry.id);
            final remoteSec = entry.updatedAt!.millisecondsSinceEpoch ~/ 1000;
            final localSec =
                localAt == null ? null : localAt.millisecondsSinceEpoch ~/ 1000;
            if (localSec != remoteSec) {
              await _registry.markInstalled(
                bundleId: entry.id,
                version: installedVersion,
                installedAt: entry.updatedAt!,
              );
              metadataRefreshed = true;
            }
          }
        }
        if (staleIds.isEmpty) return 0;

        final updatedBundles = await source.fetchBundlesByIds(staleIds);
        var importedCount = 0;
        for (final bundle in updatedBundles) {
          await _importer.importBundle(bundle);
          await _registry.markInstalled(
            bundleId: bundle.id,
            version: bundle.version,
            installedAt: bundle.updatedAt ?? _clock.now(),
          );
          importedCount++;
        }
        return importedCount;
      },
      fallbackFailure: const ContentFailure(),
    );

    if (result case Success(:final value) when value > 0 || metadataRefreshed) {
      if (!_contentUpdatedController.isClosed) {
        _contentUpdatedController.add(value);
      }
    }

    return result;
  }

  Future<void> dispose() => _contentUpdatedController.close();
}
