import 'dart:convert';

import 'package:clinical_examination/core/content/models/content_bundle_dto.dart';
import 'package:flutter/services.dart';

/// Supplies one or more content bundles from an origin (bundled assets,
/// Supabase, etc.).
abstract interface class ContentBundleSource {
  Future<List<ContentBundleDto>> loadBundles();
}

/// Reads per-system content bundles shipped inside the application package.
class AssetContentBundleSource implements ContentBundleSource {
  const AssetContentBundleSource({
    required this._assetBundle,
    required this._assetPaths,
  });

  final AssetBundle _assetBundle;
  final List<String> _assetPaths;

  @override
  Future<List<ContentBundleDto>> loadBundles() async {
    final bundles = <ContentBundleDto>[];
    for (final path in _assetPaths) {
      final raw = await _assetBundle.loadString(path);
      bundles.add(
        ContentBundleDto.fromJson(jsonDecode(raw) as Map<String, dynamic>),
      );
    }
    return bundles;
  }
}
