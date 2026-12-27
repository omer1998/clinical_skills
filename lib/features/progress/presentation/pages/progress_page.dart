import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/routing/app_routes.dart';
import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/core/utils/app_clock.dart';
import 'package:clinical_examination/core/utils/relative_date_formatter.dart';
import 'package:clinical_examination/core/widgets/app_card.dart';
import 'package:clinical_examination/core/widgets/labeled_progress_bar.dart';
import 'package:clinical_examination/core/widgets/responsive_center.dart';
import 'package:clinical_examination/core/widgets/section_header.dart';
import 'package:clinical_examination/core/widgets/state_views.dart';
import 'package:clinical_examination/core/widgets/view_state_view.dart';
import 'package:clinical_examination/features/progress/domain/entities/study_progress.dart';
import 'package:clinical_examination/features/progress/presentation/cubit/progress_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key, this.clock = const AppClock()});

  final AppClock clock;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Learning Progress')),
      body: BlocBuilder<ProgressCubit, ViewState<OverallProgress>>(
        builder: (context, state) {
          return ViewStateView<OverallProgress>(
            state: state,
            onRetry: () => context.read<ProgressCubit>().load(),
            builder: (context, progress) => RefreshIndicator(
              onRefresh: () => context.read<ProgressCubit>().refresh(),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(AppSpacing.lg),
                children: [
                  ResponsiveCenter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Overall completion',
                                style: context.textTheme.titleMedium,
                              ),
                              const SizedBox(height: AppSpacing.md),
                              LabeledProgressBar(
                                value: progress.stepCompletionFraction,
                                label: 'Examination steps completed',
                                trailing:
                                    '${progress.completedSteps} / '
                                    '${progress.totalSteps}',
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Text(
                                '${progress.completedExaminations} of '
                                '${progress.totalDetailedExaminations} detailed '
                                'examinations completed · '
                                '${progress.studiedExaminations} opened',
                                style: context.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        if (progress.recentExaminations.isEmpty)
                          const EmptyView(
                            icon: Icons.timeline_outlined,
                            title: 'No learning history yet',
                            message:
                                'Open an examination in the Library and mark '
                                'steps as completed to track your progress here.',
                          )
                        else ...[
                          const SectionHeader(title: 'Learning history'),
                          for (final item in progress.recentExaminations) ...[
                            AppCard(
                              onTap: () => context.push(
                                AppRoutes.examinationDetail(item.examinationId),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          item.examinationTitle,
                                          style: context.textTheme.titleSmall,
                                        ),
                                      ),
                                      Text(
                                        formatRelativeDate(
                                          item.lastOpenedAt,
                                          clock.now(),
                                        ),
                                        style: context.textTheme.bodySmall,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: AppSpacing.xs),
                                  Text(
                                    item.systemName,
                                    style: context.textTheme.bodySmall,
                                  ),
                                  if (item.totalSteps > 0) ...[
                                    const SizedBox(height: AppSpacing.md),
                                    LabeledProgressBar(
                                      value: item.completionFraction,
                                      label: 'Steps completed',
                                      trailing:
                                          '${item.completedSteps} / '
                                          '${item.totalSteps}',
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            const SizedBox(height: AppSpacing.md),
                          ],
                        ],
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
