import 'package:clinical_examination/core/content/content_bundle_registry.dart';
import 'package:clinical_examination/core/content/content_bundle_source.dart';
import 'package:clinical_examination/core/content/content_importer.dart';
import 'package:clinical_examination/core/errors/failure.dart';
import 'package:clinical_examination/core/errors/guard.dart';
import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/core/utils/app_clock.dart';

/// Installs every content bundle whose version is newer than the local copy.
///
/// Returns the number of bundles imported (0 when everything is already up to
/// date). A failure leaves existing local content untouched.
class ContentSeeder {
  const ContentSeeder({
    required this._source,
    required this._importer,
    required this._registry,
    required this._clock,
  });

  final ContentBundleSource _source;
  final ContentImporter _importer;
  final ContentBundleRegistry _registry;
  final AppClock _clock;

  Future<Result<int>> seed() {
    return guardLocal(
      () async {
        final bundles = await _source.loadBundles();
        var importedCount = 0;

        for (final bundle in bundles) {
          final installedVersion = await _registry.installedVersion(bundle.id);
          if (installedVersion != null && installedVersion >= bundle.version) {
            continue;
          }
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
  }
}
