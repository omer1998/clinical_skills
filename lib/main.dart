import 'dart:async';

import 'package:clinical_examination/app.dart';
import 'package:clinical_examination/core/config/supabase_config.dart';
import 'package:clinical_examination/core/content/content_seeder.dart';
import 'package:clinical_examination/core/content/content_sync_service.dart';
import 'package:clinical_examination/core/di/service_locator.dart';
import 'package:clinical_examination/features/settings/presentation/cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SupabaseClient? supabaseClient;
  if (SupabaseConfig.isConfigured) {
    await Supabase.initialize(
      url: SupabaseConfig.url,
      publishableKey: SupabaseConfig.anonKey,
    );
    supabaseClient = Supabase.instance.client;
  }

  await configureDependencies(supabaseClient: supabaseClient);
  await sl<ContentSeeder>().seed();
  await sl<ThemeCubit>().load();

  // Pull newer remote bundles in the background without blocking offline launch.
  unawaited(
    sl<ContentSyncService>().syncFromRemote().then(
      (result) => result.fold(
        onSuccess: (_) {},
        onFailure: (failure) =>
            debugPrint('Background content sync failed: ${failure.message}'),
      ),
    ),
  );

  runApp(const ClinicalExaminationApp());
}
