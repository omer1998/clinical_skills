import 'package:clinical_examination/core/constants/app_constants.dart';
import 'package:clinical_examination/core/di/service_locator.dart';
import 'package:clinical_examination/core/routing/app_router.dart';
import 'package:clinical_examination/core/theme/app_theme.dart';
import 'package:clinical_examination/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:clinical_examination/features/settings/presentation/cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ClinicalExaminationApp extends StatefulWidget {
  const ClinicalExaminationApp({super.key, this.router});

  final GoRouter? router;

  @override
  State<ClinicalExaminationApp> createState() => _ClinicalExaminationAppState();
}

class _ClinicalExaminationAppState extends State<ClinicalExaminationApp> {
  late final GoRouter _router = widget.router ?? createAppRouter();

  @override
  void dispose() {
    if (widget.router == null) {
      _router.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>.value(value: sl<ThemeCubit>()),
        BlocProvider<AuthCubit>.value(value: sl<AuthCubit>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp.router(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: themeMode,
            routerConfig: _router,
          );
        },
      ),
    );
  }
}
