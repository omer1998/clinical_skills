import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/routing/app_routes.dart';
import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/core/theme/app_colors.dart';
import 'package:clinical_examination/core/widgets/app_card.dart';
import 'package:clinical_examination/core/widgets/bullet_list.dart';
import 'package:clinical_examination/core/widgets/labeled_progress_bar.dart';
import 'package:clinical_examination/core/widgets/responsive_center.dart';
import 'package:clinical_examination/core/widgets/section_index_badge.dart';
import 'package:clinical_examination/core/widgets/view_state_view.dart';
import 'package:clinical_examination/features/examination_framework/domain/entities/examination_framework.dart';
import 'package:clinical_examination/features/examination_framework/presentation/cubit/framework_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Hierarchical framework tab: major sections -> subsections -> steps,
/// ending with examination completion and patient communication.
class FrameworkTabView extends StatelessWidget {
  const FrameworkTabView({
    super.key,
    required this.examinationId,
    this.completionSteps = const [],
  });

  final String examinationId;
  final List<String> completionSteps;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FrameworkCubit, ViewState<FrameworkViewData>>(
      builder: (context, state) {
        return ViewStateView<FrameworkViewData>(
          state: state,
          onRetry: () => context.read<FrameworkCubit>().load(examinationId),
          emptyIcon: Icons.account_tree_outlined,
          emptyTitle: 'Framework pending',
          emptyMessage:
              'Detailed examination sections for this module have not been '
              'authored yet.',
          builder: (context, data) => _FrameworkList(
            data: data,
            completionSteps: completionSteps,
          ),
        );
      },
    );
  }
}

class _FrameworkList extends StatelessWidget {
  const _FrameworkList({
    required this.data,
    required this.completionSteps,
  });

  final FrameworkViewData data;
  final List<String> completionSteps;

  @override
  Widget build(BuildContext context) {
    final total = data.framework.totalStepCount;
    final completed = data.completedStepIds.length;
    final fraction = total == 0 ? 0.0 : completed / total;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        ResponsiveCenter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppCard(
                child: LabeledProgressBar(
                  value: fraction,
                  label: 'Examination steps completed',
                  trailing: '$completed / $total',
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              for (final section in data.framework.sections) ...[
                _MajorSectionCard(
                  examinationId: data.framework.examinationId,
                  section: section,
                  completedStepIds: data.completedStepIds,
                ),
                const SizedBox(height: AppSpacing.md),
              ],
              if (completionSteps.isNotEmpty)
                Card(
                  child: ExpansionTile(
                    tilePadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.xs,
                    ),
                    childrenPadding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      0,
                      AppSpacing.lg,
                      AppSpacing.md,
                    ),
                    leading: SectionIndexBadge(
                      sectionIndex: data.framework.sections.length,
                    ),
                    title: Text(
                      'Completion & communication',
                      style: context.textTheme.titleMedium,
                    ),
                    subtitle: Text(
                      'Close the examination professionally and suggest next steps.',
                      style: context.textTheme.bodySmall,
                    ),
                    children: [
                      const Divider(),
                      const SizedBox(height: AppSpacing.sm),
                      BulletList(
                        items: completionSteps,
                        icon: Icons.arrow_right,
                        iconSize: 18,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MajorSectionCard extends StatelessWidget {
  const _MajorSectionCard({
    required this.examinationId,
    required this.section,
    required this.completedStepIds,
  });

  final String examinationId;
  final FrameworkSection section;
  final Set<String> completedStepIds;

  @override
  Widget build(BuildContext context) {
    final sectionSteps = section.allSteps;
    final completedCount = sectionSteps
        .where((step) => completedStepIds.contains(step.id))
        .length;

    return Card(
      child: ExpansionTile(
        initiallyExpanded: section.rootSectionIndex == 0,
        tilePadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.xs,
        ),
        childrenPadding: const EdgeInsets.only(bottom: AppSpacing.sm),
        leading: SectionIndexBadge(sectionIndex: section.rootSectionIndex),
        title: Text(section.title, style: context.textTheme.titleMedium),
        subtitle: Text(
          '${section.summary} · $completedCount/${sectionSteps.length}',
          style: context.textTheme.bodySmall,
        ),
        children: [
          const Divider(),
          for (final step in section.steps)
            _StepRow(
              examinationId: examinationId,
              step: step,
              isCompleted: completedStepIds.contains(step.id),
            ),
          for (final subsection in section.subsections)
            _SubsectionGroup(
              examinationId: examinationId,
              subsection: subsection,
              completedStepIds: completedStepIds,
            ),
        ],
      ),
    );
  }
}

class _SubsectionGroup extends StatelessWidget {
  const _SubsectionGroup({
    required this.examinationId,
    required this.subsection,
    required this.completedStepIds,
  });

  final String examinationId;
  final FrameworkSection subsection;
  final Set<String> completedStepIds;

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.sectionColor(subsection.rootSectionIndex);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.xs,
          ),
          child: Row(
            children: [
              Container(
                width: 3,
                height: 16,
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  subsection.title,
                  style: context.textTheme.titleSmall,
                ),
              ),
            ],
          ),
        ),
        for (final step in subsection.steps)
          _StepRow(
            examinationId: examinationId,
            step: step,
            isCompleted: completedStepIds.contains(step.id),
          ),
      ],
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.examinationId,
    required this.step,
    required this.isCompleted,
  });

  final String examinationId;
  final FrameworkStepRef step;
  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () => context.push(AppRoutes.stepDetail(examinationId, step.id)),
      leading: IconButton(
        tooltip: isCompleted ? 'Mark incomplete' : 'Mark completed',
        onPressed: () => context.read<FrameworkCubit>().toggleStep(step.id),
        icon: Icon(
          isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
          color: isCompleted
              ? AppColors.success
              : context.colors.onSurfaceVariant,
        ),
      ),
      title: Text(
        '${step.sequenceIndex + 1}. ${step.title}',
        style: context.textTheme.bodyLarge,
      ),
      subtitle: Text(
        step.revisionCue,
        style: context.textTheme.bodySmall,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (step.hasMedia)
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.xs),
              child: Icon(
                Icons.perm_media_outlined,
                size: 16,
                color: context.colors.secondary,
              ),
            ),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}
