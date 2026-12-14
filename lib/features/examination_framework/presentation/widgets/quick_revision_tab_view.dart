import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/routing/app_routes.dart';
import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/core/widgets/app_card.dart';
import 'package:clinical_examination/core/widgets/responsive_center.dart';
import 'package:clinical_examination/core/widgets/section_index_badge.dart';
import 'package:clinical_examination/core/widgets/view_state_view.dart';
import 'package:clinical_examination/features/examination_framework/domain/entities/examination_framework.dart';
import 'package:clinical_examination/features/examination_framework/presentation/cubit/framework_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Condensed view of the entire examination sequence for rapid pre-OSCE review.
class QuickRevisionTabView extends StatelessWidget {
  const QuickRevisionTabView({super.key, required this.examinationId});

  final String examinationId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FrameworkCubit, ViewState<FrameworkViewData>>(
      builder: (context, state) {
        return ViewStateView<FrameworkViewData>(
          state: state,
          onRetry: () => context.read<FrameworkCubit>().load(examinationId),
          emptyIcon: Icons.bolt_outlined,
          emptyTitle: 'Quick revision pending',
          emptyMessage:
              'A condensed revision sheet appears automatically once '
              'examination steps are authored.',
          builder: (context, data) => ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              ResponsiveCenter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Review the main sequence at a glance. Tap any item to '
                      'open its full technique and rationale.',
                      style: context.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    for (final section in data.framework.sections) ...[
                      _RevisionSectionCard(
                        examinationId: data.framework.examinationId,
                        section: section,
                      ),
                      const SizedBox(height: AppSpacing.md),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _RevisionSectionCard extends StatelessWidget {
  const _RevisionSectionCard({
    required this.examinationId,
    required this.section,
  });

  final String examinationId;
  final FrameworkSection section;

  @override
  Widget build(BuildContext context) {
    final steps = section.allSteps;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SectionIndexBadge(
                sectionIndex: section.rootSectionIndex,
                size: 28,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(section.title, style: context.textTheme.titleMedium),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          for (final (index, step) in steps.indexed) ...[
            InkWell(
              onTap: () =>
                  context.push(AppRoutes.stepDetail(examinationId, step.id)),
              borderRadius: BorderRadius.circular(AppRadius.sm),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 24,
                      child: Text(
                        '${step.sequenceIndex + 1}.',
                        style: context.textTheme.labelLarge?.copyWith(
                          color: context.colors.secondary,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(step.title, style: context.textTheme.titleSmall),
                          const SizedBox(height: 2),
                          Text(
                            step.revisionCue,
                            style: context.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (index < steps.length - 1) const Divider(),
          ],
        ],
      ),
    );
  }
}
