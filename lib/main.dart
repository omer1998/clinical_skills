import 'dart:async';

import 'package:clinical_examination/app.dart';
import 'package:clinical_examination/core/config/supabase_config.dart';
import 'package:clinical_examination/core/content/content_bundle_registry.dart';
import 'package:clinical_examination/core/content/content_sync_service.dart';
import 'package:clinical_examination/core/di/service_locator.dart';
import 'package:clinical_examination/features/settings/presentation/cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SupabaseClient? supabaseClient;
  if (SupabaseConfig.isConfigured) {
    try {
      await Supabase.initialize(
        url: SupabaseConfig.url,
        publishableKey: SupabaseConfig.anonKey,
      ).timeout(const Duration(seconds: 10));
      supabaseClient = Supabase.instance.client;
    } catch (e) {
      debugPrint('Supabase init skipped (offline/timeout): $e');
    }
  }

  await configureDependencies(supabaseClient: supabaseClient);
  await sl<ThemeCubit>().load();

  final hasLocalCache =
      await sl<ContentBundleRegistry>().hasAnyInstalledBundles();
  if (!hasLocalCache) {
    // First visit: fetch initial content from Supabase into local Drift cache
    // before rendering (bounded by timeout so offline launch never hangs).
    try {
      final result = await sl<ContentSyncService>()
          .syncFromRemote()
          .timeout(const Duration(seconds: 12));
      result.fold(
        onSuccess: (_) {},
        onFailure: (failure) =>
            debugPrint('Initial content sync failed: ${failure.message}'),
      );
    } catch (e) {
      debugPrint('Initial content sync timed out: $e');
    }
  } else {
    // Already cached locally: let Home & Library finish reading local SQLite
    // on the first frame BEFORE starting background sync so the Drift Web
    // Worker is never blocked during initial screen load.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(
        sl<ContentSyncService>().syncFromRemote().then(
          (result) => result.fold(
            onSuccess: (_) {},
            onFailure: (failure) =>
                debugPrint('Background content sync failed: ${failure.message}'),
          ),
        ),
      );
    });
  }

  runApp(const ClinicalExaminationApp());
}
