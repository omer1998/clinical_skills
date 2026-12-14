import 'dart:async';

import 'package:clinical_examination/core/content/content_bundle_registry.dart';
import 'package:clinical_examination/core/content/content_importer.dart';
import 'package:clinical_examination/core/content/supabase_content_bundle_source.dart';
import 'package:clinical_examination/core/errors/failure.dart';
import 'package:clinical_examination/core/errors/guard.dart';
import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/core/utils/app_clock.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Synchronises content bundles from Supabase into the local Drift SQLite cache
/// using a 2-step manifest check (`id, version` first; `payload` only for
/// new or outdated bundles).
///
/// Offline-first guarantee: when Supabase is unconfigured or unreachable,
/// existing cached Drift content is never deleted or modified.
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

  /// Emits the number of changed bundles whenever a sync updates or prunes
  /// cached content so open screens refresh in place.
  Stream<int> get onContentUpdated => _contentUpdatedController.stream;

  /// Pulls only remote bundles newer than the local Drift cache and prunes
  /// bundles deleted from Supabase.
  Future<Result<int>> syncFromRemote() async {
    final source = _remoteSource;
    if (source == null) return const Success(0);

    final result = await guardLocal(
      () async {
        final manifest = await source.fetchManifest();
        final remoteIds = manifest.map((entry) => entry.id).toSet();

        // Prune locally cached bundles that were deleted in Supabase (only
        // when the remote manifest is non-empty so transient empty responses
        // never wipe the student's offline cache).
        var changedCount = 0;
        if (remoteIds.isNotEmpty) {
          final localIds = await _registry.installedBundleIds();
          for (final localId in localIds) {
            if (!remoteIds.contains(localId)) {
              await _importer.deleteBundleSystem(localId);
              changedCount++;
            }
          }
        }

        final staleIds = <String>[];
        for (final entry in manifest) {
          final installedVersion = await _registry.installedVersion(entry.id);
          if (installedVersion == null || installedVersion < entry.version) {
            staleIds.add(entry.id);
          }
        }
        if (staleIds.isEmpty) return changedCount;

        final updatedBundles = await source.fetchBundlesByIds(staleIds);
        for (final bundle in updatedBundles) {
          await _importer.importBundle(bundle);
          await _registry.markInstalled(
            bundleId: bundle.id,
            version: bundle.version,
            installedAt: _clock.now(),
          );
          changedCount++;
        }
        return changedCount;
      },
      fallbackFailure: const ContentFailure(),
    );

    if (result case Success(:final value) when value > 0) {
      if (!_contentUpdatedController.isClosed) {
        _contentUpdatedController.add(value);
      }
    }

    return result;
  }

  Future<void> dispose() => _contentUpdatedController.close();
}
