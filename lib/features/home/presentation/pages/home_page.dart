import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/routing/app_routes.dart';
import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/core/utils/app_clock.dart';
import 'package:clinical_examination/core/utils/relative_date_formatter.dart';
import 'package:clinical_examination/core/widgets/app_card.dart';
import 'package:clinical_examination/core/widgets/app_logo.dart';
import 'package:clinical_examination/core/widgets/labeled_progress_bar.dart';
import 'package:clinical_examination/core/widgets/responsive_center.dart';
import 'package:clinical_examination/core/widgets/section_header.dart';
import 'package:clinical_examination/core/widgets/view_state_view.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/clinical_system.dart';
import 'package:clinical_examination/features/examination_library/presentation/widgets/system_icon_mapper.dart';
import 'package:clinical_examination/features/home/domain/entities/home_dashboard.dart';
import 'package:clinical_examination/features/home/presentation/cubit/home_cubit.dart';
import 'package:clinical_examination/features/progress/domain/entities/study_progress.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, this.clock = const AppClock()});

  final AppClock clock;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const AppLogo.horizontal(height: 28)),
      body: BlocBuilder<HomeCubit, ViewState<HomeDashboard>>(
        builder: (context, state) {
          return ViewStateView<HomeDashboard>(
            state: state,
            onRetry: () => context.read<HomeCubit>().load(),
            builder: (context, dashboard) => RefreshIndicator(
              onRefresh: () => context.read<HomeCubit>().refresh(),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(AppSpacing.lg),
                children: [
                  ResponsiveCenter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const _WelcomeSection(),
                        const SizedBox(height: AppSpacing.lg),
                        _LearningHeroCard(dashboard: dashboard),
                        const SizedBox(height: AppSpacing.xl),
                        if (dashboard.progress.recentExaminations.isNotEmpty) ...[
                          _RecentExaminationsSection(
                            items: dashboard.progress.recentExaminations,
                            now: clock.now(),
                          ),
                          const SizedBox(height: AppSpacing.xl),
                        ],
                        if (dashboard.progress.dueForRevision.isNotEmpty) ...[
                          _RecommendedRevisionSection(
                            items: dashboard.progress.dueForRevision,
                            now: clock.now(),
                          ),
                          const SizedBox(height: AppSpacing.xl),
                        ],
                        _QuickSystemsSection(systems: dashboard.systems),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _WelcomeSection extends StatelessWidget {
  const _WelcomeSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Clinical Examination Learning',
          style: context.textTheme.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          'Understand frameworks, visualise technique, perform systematically '
          'and prepare for OSCE stations.',
          style: context.textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _LearningHeroCard extends StatelessWidget {
  const _LearningHeroCard({required this.dashboard});

  final HomeDashboard dashboard;

  @override
  Widget build(BuildContext context) {
    final progress = dashboard.progress;
    final latest = progress.recentExaminations.isNotEmpty
        ? progress.recentExaminations.first
        : null;
    final featured = dashboard.featuredExamination;

    return AppCard(
      onTap: latest != null
          ? () => context.push(
                AppRoutes.examinationDetail(latest.examinationId),
              )
          : (featured != null
              ? () => context.push(AppRoutes.examinationDetail(featured.id))
              : null),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  latest != null ? 'CONTINUE LEARNING' : 'RECOMMENDED START',
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colors.secondary,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => context.go(AppRoutes.progress),
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text('All progress'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          if (latest != null) ...[
            Text(
              latest.examinationTitle,
              style: context.textTheme.titleMedium,
            ),
            const SizedBox(height: 2),
            Text(latest.systemName, style: context.textTheme.bodySmall),
          ] else if (featured != null) ...[
            Text(featured.title, style: context.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(
              featured.description,
              style: context.textTheme.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          LabeledProgressBar(
            value: progress.stepCompletionFraction,
            label:
                '${progress.completedExaminations} of '
                '${progress.totalDetailedExaminations} detailed modules completed',
            trailing:
                '${progress.completedSteps} / ${progress.totalSteps} steps',
          ),
          if (latest != null || featured != null) ...[
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => context.push(
                  AppRoutes.examinationDetail(
                    latest?.examinationId ?? featured!.id,
                  ),
                ),
                icon: Icon(
                  latest != null
                      ? Icons.arrow_forward
                      : Icons.play_arrow_outlined,
                ),
                label: Text(
                  latest != null ? 'Resume module' : 'Begin examination',
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _RecentExaminationsSection extends StatelessWidget {
  const _RecentExaminationsSection({
    required this.items,
    required this.now,
  });

  final List<ExaminationProgress> items;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final visible = items.take(3).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Recently studied'),
        for (final item in visible) ...[
          AppCard(
            onTap: () =>
                context.push(AppRoutes.examinationDetail(item.examinationId)),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.examinationTitle,
                        style: context.textTheme.titleSmall,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${item.systemName} · '
                        '${formatRelativeDate(item.lastOpenedAt, now)}',
                        style: context.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
      ],
    );
  }
}

class _RecommendedRevisionSection extends StatelessWidget {
  const _RecommendedRevisionSection({
    required this.items,
    required this.now,
  });

  final List<ExaminationProgress> items;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final visible = items.take(2).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'Recommended revision',
          subtitle: 'In-progress modules or topics due for review.',
        ),
        for (final item in visible) ...[
          AppCard(
            onTap: () =>
                context.push(AppRoutes.examinationDetail(item.examinationId)),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            child: Row(
              children: [
                Icon(Icons.history_edu_outlined, color: context.colors.secondary),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.examinationTitle,
                        style: context.textTheme.titleSmall,
                      ),
                      Text(
                        'Last studied ${formatRelativeDate(item.lastOpenedAt, now)}',
                        style: context.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
      ],
    );
  }
}

class _QuickSystemsSection extends StatelessWidget {
  const _QuickSystemsSection({required this.systems});

  final List<ClinicalSystem> systems;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Clinical systems',
          actionLabel: 'View all',
          onAction: () => context.go(AppRoutes.library),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: systems.length,
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 220,
            mainAxisSpacing: AppSpacing.md,
            crossAxisSpacing: AppSpacing.md,
            childAspectRatio: 1.45,
          ),
          itemBuilder: (context, index) {
            final system = systems[index];
            return AppCard(
              onTap: () => context.push(AppRoutes.systemDetail(system.id)),
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    iconForClinicalSystem(system.iconKey),
                    color: context.colors.secondary,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        system.name,
                        style: context.textTheme.titleSmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '${system.examinationCount} modules',
                        style: context.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
