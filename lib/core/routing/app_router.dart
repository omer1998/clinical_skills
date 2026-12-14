import 'package:clinical_examination/core/di/service_locator.dart';
import 'package:clinical_examination/core/routing/app_routes.dart';
import 'package:clinical_examination/core/routing/app_shell_scaffold.dart';
import 'package:clinical_examination/features/auth/presentation/pages/sign_in_page.dart';
import 'package:clinical_examination/features/clinical_signs/presentation/cubit/clinical_sign_detail_cubit.dart';
import 'package:clinical_examination/features/clinical_signs/presentation/cubit/clinical_signs_cubit.dart';
import 'package:clinical_examination/features/clinical_signs/presentation/pages/clinical_sign_detail_page.dart';
import 'package:clinical_examination/features/clinical_signs/presentation/pages/clinical_signs_page.dart';
import 'package:clinical_examination/features/examination_detail/presentation/cubit/examination_detail_cubit.dart';
import 'package:clinical_examination/features/examination_detail/presentation/pages/examination_detail_page.dart';
import 'package:clinical_examination/features/examination_framework/presentation/cubit/framework_cubit.dart';
import 'package:clinical_examination/features/examination_library/presentation/cubit/library_cubit.dart';
import 'package:clinical_examination/features/examination_library/presentation/cubit/system_detail_cubit.dart';
import 'package:clinical_examination/features/examination_library/presentation/pages/library_page.dart';
import 'package:clinical_examination/features/examination_library/presentation/pages/system_detail_page.dart';
import 'package:clinical_examination/features/examination_steps/presentation/cubit/step_detail_cubit.dart';
import 'package:clinical_examination/features/examination_steps/presentation/pages/step_detail_page.dart';
import 'package:clinical_examination/features/home/presentation/cubit/home_cubit.dart';
import 'package:clinical_examination/features/home/presentation/pages/home_page.dart';
import 'package:clinical_examination/features/practice/presentation/pages/practice_page.dart';
import 'package:clinical_examination/features/progress/presentation/cubit/progress_cubit.dart';
import 'package:clinical_examination/features/progress/presentation/pages/progress_page.dart';
import 'package:clinical_examination/features/settings/presentation/pages/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Builds the student application [GoRouter] with 5 bottom-navigation branches.
GoRouter createAppRouter({GlobalKey<NavigatorState>? rootNavigatorKey}) {
  final navigatorKey = rootNavigatorKey ?? GlobalKey<NavigatorState>();

  return GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: AppRoutes.home,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShellScaffold(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => BlocProvider(
                  create: (_) => sl<HomeCubit>()..load(),
                  child: const HomePage(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.library,
                builder: (context, state) => BlocProvider(
                  create: (_) => sl<LibraryCubit>()..load(),
                  child: const LibraryPage(),
                ),
                routes: [
                  GoRoute(
                    path: 'system/:systemId',
                    builder: (context, state) {
                      final systemId = state.pathParameters['systemId']!;
                      return BlocProvider(
                        create: (_) => sl<SystemDetailCubit>()..load(systemId),
                        child: SystemDetailPage(systemId: systemId),
                      );
                    },
                  ),
                  GoRoute(
                    path: 'signs',
                    builder: (context, state) => BlocProvider(
                      create: (_) => sl<ClinicalSignsCubit>()..load(),
                      child: const ClinicalSignsPage(),
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.practice,
                builder: (context, state) => const PracticePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.progress,
                builder: (context, state) => BlocProvider(
                  create: (_) => sl<ProgressCubit>()..load(),
                  child: const ProgressPage(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        parentNavigatorKey: navigatorKey,
        path: AppRoutes.signIn,
        builder: (context, state) => SignInPage(
          redirectTo: state.uri.queryParameters['from'],
        ),
      ),
      GoRoute(
        parentNavigatorKey: navigatorKey,
        path: AppRoutes.clinicalSignDetailPattern,
        builder: (context, state) {
          final signId = state.pathParameters['signId']!;
          return BlocProvider(
            create: (_) => sl<ClinicalSignDetailCubit>()..load(signId),
            child: ClinicalSignDetailPage(signId: signId),
          );
        },
      ),
      GoRoute(
        parentNavigatorKey: navigatorKey,
        path: AppRoutes.examinationDetailPattern,
        builder: (context, state) {
          final examinationId = state.pathParameters['examinationId']!;
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) =>
                    sl<ExaminationDetailCubit>()..load(examinationId),
              ),
              BlocProvider(
                create: (_) => sl<FrameworkCubit>()..load(examinationId),
              ),
            ],
            child: ExaminationDetailPage(examinationId: examinationId),
          );
        },
      ),
      GoRoute(
        parentNavigatorKey: navigatorKey,
        path: AppRoutes.stepDetailPattern,
        builder: (context, state) {
          final examinationId = state.pathParameters['examinationId']!;
          final stepId = state.pathParameters['stepId']!;
          return BlocProvider(
            create: (_) => sl<StepDetailCubit>()
              ..load(examinationId: examinationId, stepId: stepId),
            child: StepDetailPage(
              examinationId: examinationId,
              stepId: stepId,
            ),
          );
        },
      ),
    ],
  );
}
