import 'package:clinical_examination/core/database/app_database.dart';

/// Bookkeeping of which content bundle versions are cached locally in Drift.
class ContentBundleRegistry {
  const ContentBundleRegistry(this._db);

  final AppDatabase _db;

  Future<bool> hasAnyInstalledBundles() async {
    final rows = await _db.select(_db.contentBundles).get();
    return rows.isNotEmpty;
  }

  Future<Set<String>> installedBundleIds() async {
    final rows = await _db.select(_db.contentBundles).get();
    return rows.map((row) => row.id).toSet();
  }

  Future<int?> installedVersion(String bundleId) async {
    final row = await (_db.select(_db.contentBundles)
          ..where((bundle) => bundle.id.equals(bundleId)))
        .getSingleOrNull();
    return row?.version;
  }

  Future<void> markInstalled({
    required String bundleId,
    required int version,
    required DateTime installedAt,
  }) {
    return _db.into(_db.contentBundles).insertOnConflictUpdate(
          ContentBundlesCompanion.insert(
            id: bundleId,
            version: version,
            importedAt: installedAt,
          ),
        );
  }

  Future<void> removeBundle(String bundleId) async {
    await (_db.delete(_db.contentBundles)
          ..where((bundle) => bundle.id.equals(bundleId)))
        .go();
  }
}
