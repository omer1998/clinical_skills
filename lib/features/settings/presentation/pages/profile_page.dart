import 'package:clinical_examination/core/constants/app_constants.dart';
import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/content/content_sync_service.dart';
import 'package:clinical_examination/core/di/service_locator.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/routing/app_routes.dart';
import 'package:clinical_examination/core/widgets/app_card.dart';
import 'package:clinical_examination/core/widgets/app_logo.dart';
import 'package:clinical_examination/core/widgets/info_chip.dart';
import 'package:clinical_examination/core/widgets/responsive_center.dart';
import 'package:clinical_examination/core/widgets/section_header.dart';
import 'package:clinical_examination/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:clinical_examination/features/settings/presentation/cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> _syncNow(BuildContext context) async {
    final result = await sl<ContentSyncService>().syncFromRemote();
    if (!context.mounted) return;
    final message = result.fold(
      onSuccess: (count) => count == 0
          ? 'Local content is already up to date.'
          : 'Updated $count clinical system bundle(s) from Supabase.',
      onFailure: (failure) => failure.message,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Settings')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          ResponsiveCenter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  title: 'Appearance',
                  subtitle: 'Light theme is enabled by default for reading.',
                ),
                BlocBuilder<ThemeCubit, ThemeMode>(
                  builder: (context, mode) {
                    return AppCard(
                      child: SizedBox(
                        width: double.infinity,
                        child: SegmentedButton<ThemeMode>(
                          segments: const [
                            ButtonSegment(
                              value: ThemeMode.light,
                              icon: Icon(Icons.light_mode_outlined),
                              label: Text('Light'),
                            ),
                            ButtonSegment(
                              value: ThemeMode.dark,
                              icon: Icon(Icons.dark_mode_outlined),
                              label: Text('Dark'),
                            ),
                            ButtonSegment(
                              value: ThemeMode.system,
                              icon: Icon(Icons.brightness_auto_outlined),
                              label: Text('System'),
                            ),
                          ],
                          selected: {mode},
                          onSelectionChanged: (selected) {
                            context
                                .read<ThemeCubit>()
                                .updateThemeMode(selected.first);
                          },
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.xl),
                const SectionHeader(title: 'Offline content & sync'),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          Icons.offline_pin_outlined,
                          color: context.colors.secondary,
                        ),
                        title: const Text('Local-first storage active'),
                        subtitle: const Text(
                          'Clinical systems and examinations are stored locally '
                          'in SQLite and remain available offline.',
                        ),
                      ),
                      if (sl<ContentSyncService>().isEnabled) ...[
                        const SizedBox(height: AppSpacing.sm),
                        OutlinedButton.icon(
                          onPressed: () => _syncNow(context),
                          icon: const Icon(Icons.sync),
                          label: const Text('Sync latest content from Supabase'),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                const SectionHeader(title: 'Account'),
                BlocBuilder<AuthCubit, AuthViewState>(
                  builder: (context, authState) {
                    final user = authState.user;

                    return AppCard(
                      child: user == null
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: Icon(Icons.person_outline),
                                  title: Text('Offline learner mode'),
                                  subtitle: Text(
                                    'No account is required for offline '
                                    'learning. Optional sign-in enables '
                                    'future cloud progress sync.',
                                  ),
                                ),
                                if (authState.isRemoteEnabled) ...[
                                  const SizedBox(height: AppSpacing.sm),
                                  FilledButton.tonalIcon(
                                    onPressed: () =>
                                        context.push(AppRoutes.signIn),
                                    icon: const Icon(Icons.login),
                                    label: const Text('Sign in'),
                                  ),
                                ],
                              ],
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            user.displayName,
                                            style:
                                                context.textTheme.titleMedium,
                                          ),
                                          Text(
                                            user.email,
                                            style: context.textTheme.bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                    InfoChip(
                                      label: user.role.label,
                                      color: user.isStaff
                                          ? context.colors.secondary
                                          : null,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: AppSpacing.md),
                                OutlinedButton.icon(
                                  onPressed: authState.isBusy
                                      ? null
                                      : () => context
                                          .read<AuthCubit>()
                                          .signOut(),
                                  icon: const Icon(Icons.logout),
                                  label: const Text('Sign out'),
                                ),
                              ],
                            ),
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.xl),
                const SectionHeader(title: 'About'),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AppLogo.horizontal(height: 30),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        '${AppConstants.appName} v${AppConstants.appVersion}',
                        style: context.textTheme.titleSmall,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Interactive clinical physical examination learning '
                        'platform for undergraduate medical students. Sample '
                        'content is marked for clinical faculty review before '
                        'publication.',
                        style: context.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
