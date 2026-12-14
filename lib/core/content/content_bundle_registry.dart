import 'package:clinical_examination/core/database/app_database.dart';

/// Bookkeeping of which content bundle versions are installed locally.
class ContentBundleRegistry {
  const ContentBundleRegistry(this._db);

  final AppDatabase _db;

  Future<int?> installedVersion(String bundleId) async {
    final row = await (_db.select(_db.contentBundles)
          ..where((bundle) => bundle.id.equals(bundleId)))
        .getSingleOrNull();
    return row?.version;
  }

  Future<DateTime?> installedAt(String bundleId) async {
    final row = await (_db.select(_db.contentBundles)
          ..where((bundle) => bundle.id.equals(bundleId)))
        .getSingleOrNull();
    return row?.importedAt;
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
}
