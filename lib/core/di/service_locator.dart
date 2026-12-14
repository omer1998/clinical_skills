import 'package:clinical_examination/core/constants/app_constants.dart';
import 'package:clinical_examination/core/content/content_bundle_registry.dart';
import 'package:clinical_examination/core/content/content_bundle_source.dart';
import 'package:clinical_examination/core/content/content_importer.dart';
import 'package:clinical_examination/core/content/content_seeder.dart';
import 'package:clinical_examination/core/content/content_sync_service.dart';
import 'package:clinical_examination/core/database/app_database.dart';
import 'package:clinical_examination/core/utils/app_clock.dart';
import 'package:clinical_examination/features/auth/data/repositories/supabase_auth_repository.dart';
import 'package:clinical_examination/features/auth/domain/repositories/auth_repository.dart';
import 'package:clinical_examination/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:clinical_examination/features/clinical_signs/data/datasources/clinical_signs_local_datasource.dart';
import 'package:clinical_examination/features/clinical_signs/data/repositories/clinical_signs_repository_impl.dart';
import 'package:clinical_examination/features/clinical_signs/domain/repositories/clinical_signs_repository.dart';
import 'package:clinical_examination/features/clinical_signs/presentation/cubit/clinical_sign_detail_cubit.dart';
import 'package:clinical_examination/features/clinical_signs/presentation/cubit/clinical_signs_cubit.dart';
import 'package:clinical_examination/features/examination_detail/data/datasources/examination_detail_local_datasource.dart';
import 'package:clinical_examination/features/examination_detail/data/repositories/examination_detail_repository_impl.dart';
import 'package:clinical_examination/features/examination_detail/domain/repositories/examination_detail_repository.dart';
import 'package:clinical_examination/features/examination_detail/presentation/cubit/examination_detail_cubit.dart';
import 'package:clinical_examination/features/examination_framework/data/datasources/framework_local_datasource.dart';
import 'package:clinical_examination/features/examination_framework/data/repositories/framework_repository_impl.dart';
import 'package:clinical_examination/features/examination_framework/domain/repositories/framework_repository.dart';
import 'package:clinical_examination/features/examination_framework/presentation/cubit/framework_cubit.dart';
import 'package:clinical_examination/features/examination_library/data/datasources/library_local_datasource.dart';
import 'package:clinical_examination/features/examination_library/data/repositories/library_repository_impl.dart';
import 'package:clinical_examination/features/examination_library/domain/repositories/library_repository.dart';
import 'package:clinical_examination/features/examination_library/domain/usecases/get_system_catalogue.dart';
import 'package:clinical_examination/features/examination_library/presentation/cubit/library_cubit.dart';
import 'package:clinical_examination/features/examination_library/presentation/cubit/system_detail_cubit.dart';
import 'package:clinical_examination/features/examination_steps/data/datasources/step_local_datasource.dart';
import 'package:clinical_examination/features/examination_steps/data/repositories/step_repository_impl.dart';
import 'package:clinical_examination/features/examination_steps/domain/repositories/step_repository.dart';
import 'package:clinical_examination/features/examination_steps/presentation/cubit/step_detail_cubit.dart';
import 'package:clinical_examination/features/home/domain/usecases/get_home_dashboard.dart';
import 'package:clinical_examination/features/home/presentation/cubit/home_cubit.dart';
import 'package:clinical_examination/features/progress/data/datasources/progress_local_datasource.dart';
import 'package:clinical_examination/features/progress/data/repositories/progress_repository_impl.dart';
import 'package:clinical_examination/features/progress/domain/repositories/progress_repository.dart';
import 'package:clinical_examination/features/progress/presentation/cubit/progress_cubit.dart';
import 'package:clinical_examination/features/settings/data/datasources/settings_local_datasource.dart';
import 'package:clinical_examination/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:clinical_examination/features/settings/domain/repositories/settings_repository.dart';
import 'package:clinical_examination/features/settings/presentation/cubit/theme_cubit.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final GetIt sl = GetIt.instance;

/// Registers all core services and student feature dependencies.
Future<void> configureDependencies({
  AppDatabase? database,
  AppClock clock = const AppClock(),
  ContentBundleSource? contentBundleSource,
  SupabaseClient? supabaseClient,
}) async {
  await sl.reset();

  // Core
  sl.registerSingleton<AppClock>(clock);
  sl.registerSingleton<AppDatabase>(
    database ?? AppDatabase.open(),
    dispose: (db) => db.close(),
  );
  sl.registerLazySingleton<ContentBundleSource>(
    () =>
        contentBundleSource ??
        AssetContentBundleSource(
          assetBundle: rootBundle,
          assetPaths: AppConstants.bundledContentAssets,
        ),
  );
  sl.registerLazySingleton(() => ContentImporter(sl()));
  sl.registerLazySingleton(() => ContentBundleRegistry(sl()));
  sl.registerLazySingleton(
    () => ContentSeeder(
      source: sl(),
      importer: sl(),
      registry: sl(),
      clock: sl(),
    ),
  );
  sl.registerLazySingleton(
    () => ContentSyncService(
      client: supabaseClient,
      importer: sl(),
      registry: sl(),
      clock: sl(),
    ),
    dispose: (sync) => sync.dispose(),
  );

  // Auth
  sl.registerLazySingleton<AuthRepository>(
    () => SupabaseAuthRepository(supabaseClient),
    dispose: (repo) {
      if (repo is SupabaseAuthRepository) repo.dispose();
    },
  );
  sl.registerLazySingleton(() => AuthCubit(sl()));

  // Features
  _registerLibraryFeature();
  _registerClinicalSignsFeature();
  _registerProgressFeature();
  _registerFrameworkFeature();
  _registerExaminationDetailFeature();
  _registerStepsFeature();
  _registerSettingsFeature();
  _registerHomeFeature();
}

void _registerLibraryFeature() {
  sl.registerLazySingleton(() => LibraryLocalDatasource(sl()));
  sl.registerLazySingleton<LibraryRepository>(
    () => LibraryRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => GetSystemCatalogue(sl()));
  sl.registerFactory(
    () => LibraryCubit(
      sl(),
      contentUpdates: sl<ContentSyncService>().onContentUpdated,
    ),
  );
  sl.registerFactory(() => SystemDetailCubit(sl()));
}

void _registerClinicalSignsFeature() {
  sl.registerLazySingleton(() => ClinicalSignsLocalDatasource(sl()));
  sl.registerLazySingleton<ClinicalSignsRepository>(
    () => ClinicalSignsRepositoryImpl(sl()),
  );
  sl.registerFactory(
    () => ClinicalSignsCubit(
      sl(),
      contentUpdates: sl<ContentSyncService>().onContentUpdated,
    ),
  );
  sl.registerFactory(() => ClinicalSignDetailCubit(sl()));
}

void _registerProgressFeature() {
  sl.registerLazySingleton(
    () => ProgressLocalDatasource(db: sl(), clock: sl()),
  );
  sl.registerLazySingleton<ProgressRepository>(
    () => ProgressRepositoryImpl(sl()),
  );
  sl.registerFactory(() => ProgressCubit(sl()));
}

void _registerFrameworkFeature() {
  sl.registerLazySingleton(() => FrameworkLocalDatasource(sl()));
  sl.registerLazySingleton<FrameworkRepository>(
    () => FrameworkRepositoryImpl(sl()),
  );
  sl.registerFactory(
    () => FrameworkCubit(
      frameworkRepository: sl(),
      progressRepository: sl(),
    ),
  );
}

void _registerExaminationDetailFeature() {
  sl.registerLazySingleton(() => ExaminationDetailLocalDatasource(sl()));
  sl.registerLazySingleton<ExaminationDetailRepository>(
    () => ExaminationDetailRepositoryImpl(sl()),
  );
  sl.registerFactory(
    () => ExaminationDetailCubit(
      detailRepository: sl(),
      progressRepository: sl(),
    ),
  );
}

void _registerStepsFeature() {
  sl.registerLazySingleton(() => StepLocalDatasource(sl()));
  sl.registerLazySingleton<StepRepository>(() => StepRepositoryImpl(sl()));
  sl.registerFactory(
    () => StepDetailCubit(
      stepRepository: sl(),
      progressRepository: sl(),
    ),
  );
}

void _registerSettingsFeature() {
  sl.registerLazySingleton(() => SettingsLocalDatasource(sl()));
  sl.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => ThemeCubit(sl()));
}

void _registerHomeFeature() {
  sl.registerLazySingleton(
    () => GetHomeDashboard(
      libraryRepository: sl(),
      progressRepository: sl(),
    ),
  );
  sl.registerFactory(
    () => HomeCubit(
      getHomeDashboard: sl(),
      progressRepository: sl(),
      contentUpdates: sl<ContentSyncService>().onContentUpdated,
    ),
  );
}
