import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/content/models/media_item.dart';
import 'package:clinical_examination/core/content/models/step_abnormality.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/routing/app_routes.dart';
import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/core/theme/app_colors.dart';
import 'package:clinical_examination/core/widgets/app_card.dart';
import 'package:clinical_examination/core/widgets/bullet_list.dart';
import 'package:clinical_examination/core/widgets/labeled_content_block.dart';
import 'package:clinical_examination/core/widgets/media/media_viewer_card.dart';
import 'package:clinical_examination/core/widgets/responsive_center.dart';
import 'package:clinical_examination/core/widgets/section_index_badge.dart';
import 'package:clinical_examination/core/widgets/view_state_view.dart';
import 'package:clinical_examination/features/examination_steps/domain/entities/examination_step.dart';
import 'package:clinical_examination/features/examination_steps/presentation/cubit/step_detail_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class StepDetailPage extends StatelessWidget {
  const StepDetailPage({
    super.key,
    required this.examinationId,
    required this.stepId,
  });

  final String examinationId;
  final String stepId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StepDetailCubit, ViewState<StepDetailData>>(
      builder: (context, state) {
        final data = switch (state) {
          ViewLoaded(:final data) => data,
          _ => null,
        };
        final step = data?.step;

        return Scaffold(
          appBar: AppBar(
            title: Text(
              step == null
                  ? 'Examination step'
                  : 'Step ${step.sequenceIndex + 1} of '
                      '${step.totalStepsInExamination}',
            ),
            bottom: step == null
                ? null
                : PreferredSize(
                    preferredSize: const Size.fromHeight(3),
                    child: LinearProgressIndicator(
                      value: (step.sequenceIndex + 1) /
                          step.totalStepsInExamination,
                      minHeight: 3,
                      color: context.colors.secondary,
                      backgroundColor: context.colors.surfaceContainerLow,
                    ),
                  ),
          ),
          body: SelectionArea(
            child: ViewStateView<StepDetailData>(
              state: state,
              onRetry: () => context
                  .read<StepDetailCubit>()
                  .load(examinationId: examinationId, stepId: stepId),
              builder: (context, loaded) => _StepBody(data: loaded),
            ),
          ),
          bottomNavigationBar: data == null
              ? null
              : _StepNavigationBar(data: data),
        );
      },
    );
  }
}

/// Visuals first, followed by action-oriented "How to perform", concise "Why",
/// "Normal finding", expandable "Explore abnormalities", and "Avoid".
class _StepBody extends StatelessWidget {
  const _StepBody({required this.data});

  final StepDetailData data;

  @override
  Widget build(BuildContext context) {
    final step = data.step;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        ResponsiveCenter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SectionIndexBadge(
                    sectionIndex: step.rootSectionIndex,
                    size: 28,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      step.sectionTitle,
                      style: context.textTheme.labelLarge?.copyWith(
                        color: AppColors.sectionColor(step.rootSectionIndex),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(step.title, style: context.textTheme.headlineSmall),
              const SizedBox(height: AppSpacing.md),
              _CompletionToggleButton(
                isCompleted: data.isCompleted,
                onPressed: () =>
                    context.read<StepDetailCubit>().toggleCompletion(),
              ),
              const SizedBox(height: AppSpacing.xl),

              // 1. Visuals first so students see the manoeuvre before reading.
              if (step.media.isNotEmpty) _StepMediaSection(media: step.media),

              // 2. POSITIONING: prominent Patient & Doctor position cards.
              if (step.patientPositioning != null ||
                  step.examinerPositioning != null)
                LabeledContentBlock(
                  title: 'Positioning & setup',
                  icon: Icons.accessibility_new_outlined,
                  accentColor: context.colors.secondary,
                  child: _PositioningSection(
                    patientPositioning: step.patientPositioning,
                    examinerPositioning: step.examinerPositioning,
                  ),
                ),

              // 3. HOW TO PERFORM: numbered action steps or technique guide.
              LabeledContentBlock(
                title: 'How to perform',
                icon: Icons.pan_tool_alt_outlined,
                child: _HowToPerformCard(step: step),
              ),

              // 3. WHY: clinical rationale.
              if (step.rationale != null)
                LabeledContentBlock(
                  title: 'Why it matters',
                  icon: Icons.lightbulb_outline,
                  child: ContentParagraph(step.rationale!),
                ),

              // 4. NORMAL FINDING: expected baseline.
              if (step.normal != null)
                LabeledContentBlock(
                  title: 'Expected normal finding',
                  icon: Icons.check_circle_outline,
                  accentColor: AppColors.success,
                  child: AppCard(child: ContentParagraph(step.normal!)),
                ),

              // 5. EXPLORE ABNORMALITIES: expandable clinical details.
              if (step.abnormal.isNotEmpty)
                LabeledContentBlock(
                  title: 'Explore abnormalities (${step.abnormal.length})',
                  icon: Icons.warning_amber_outlined,
                  accentColor: AppColors.warning,
                  child: _ExploreAbnormalitiesList(abnormalities: step.abnormal),
                ),

              // 6. AVOID: collapsible common mistakes.
              if (step.mistakes.isNotEmpty)
                Card(
                  child: ExpansionTile(
                    leading: const Icon(
                      Icons.error_outline,
                      size: 20,
                      color: AppColors.error,
                    ),
                    title: Text(
                      'Avoid (${step.mistakes.length} common mistakes)',
                      style: context.textTheme.titleSmall,
                    ),
                    childrenPadding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      0,
                      AppSpacing.lg,
                      AppSpacing.md,
                    ),
                    children: [
                      BulletList(
                        items: step.mistakes,
                        icon: Icons.close,
                        iconSize: 16,
                        iconColor: AppColors.error,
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

class _PositioningSection extends StatelessWidget {
  const _PositioningSection({
    this.patientPositioning,
    this.examinerPositioning,
  });

  final String? patientPositioning;
  final String? examinerPositioning;

  @override
  Widget build(BuildContext context) {
    final cards = <Widget>[
      if (patientPositioning != null)
        _PositionCard(
          icon: Icons.airline_seat_recline_normal,
          roleLabel: 'PATIENT POSITION',
          description: patientPositioning!,
          accent: context.colors.secondary,
        ),
      if (examinerPositioning != null)
        _PositionCard(
          icon: Icons.medical_services_outlined,
          roleLabel: 'DOCTOR POSITION',
          description: examinerPositioning!,
          accent: context.colors.primary,
        ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        if (cards.length == 2 && constraints.maxWidth >= 560) {
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: cards[0]),
                const SizedBox(width: AppSpacing.md),
                Expanded(child: cards[1]),
              ],
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (idx, card) in cards.indexed) ...[
              card,
              if (idx < cards.length - 1) const SizedBox(height: AppSpacing.sm),
            ],
          ],
        );
      },
    );
  }
}

class _PositionCard extends StatelessWidget {
  const _PositionCard({
    required this.icon,
    required this.roleLabel,
    required this.description,
    required this.accent,
  });

  final IconData icon;
  final String roleLabel;
  final String description;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: accent.withValues(alpha: 0.28)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Icon(icon, size: 20, color: accent),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  roleLabel,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: accent,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.7,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  description,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.onSurface,
                    fontWeight: FontWeight.w500,
                    height: 1.45,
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

class _HowToPerformCard extends StatelessWidget {
  const _HowToPerformCard({required this.step});

  final ExaminationStep step;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: step.techniqueSteps.isNotEmpty
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (index, action) in step.techniqueSteps.indexed)
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: index < step.techniqueSteps.length - 1
                          ? AppSpacing.md
                          : 0,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: context.colors.secondary
                                .withValues(alpha: 0.14),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${index + 1}',
                            style: context.textTheme.labelMedium?.copyWith(
                              color: context.colors.secondary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(child: ContentParagraph(action)),
                      ],
                    ),
                  ),
              ],
            )
          : ContentParagraph(step.technique),
    );
  }
}

class _ExploreAbnormalitiesList extends StatelessWidget {
  const _ExploreAbnormalitiesList({required this.abnormalities});

  final List<StepAbnormality> abnormalities;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final item in abnormalities) ...[
          if (item.hasDetails)
            Card(
              child: ExpansionTile(
                tilePadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: 2,
                ),
                childrenPadding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  0,
                  AppSpacing.lg,
                  AppSpacing.md,
                ),
                leading: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.warning,
                    shape: BoxShape.circle,
                  ),
                ),
                title: Text(item.title, style: context.textTheme.titleSmall),
                children: [
                  const Divider(),
                  const SizedBox(height: AppSpacing.sm),
                  if (item.features != null) ...[
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'WHAT YOU SEE / FEEL',
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colors.secondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: ContentParagraph(item.features!),
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                  if (item.significance != null) ...[
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'CLINICAL MEANING',
                        style: context.textTheme.labelSmall?.copyWith(
                          color: AppColors.warning,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: ContentParagraph(item.significance!),
                    ),
                  ],
                  if (item.linkedSignId != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: ActionChip(
                        avatar: Icon(
                          Icons.biotech_outlined,
                          size: 16,
                          color: context.colors.secondary,
                        ),
                        label: const Text('Open full clinical sign'),
                        onPressed: () => context.push(
                          AppRoutes.clinicalSignDetail(item.linkedSignId!),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            )
          else
            AppCard(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 7),
                    child: Icon(
                      Icons.circle,
                      size: 7,
                      color: AppColors.warning,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(child: ContentParagraph(item.title)),
                ],
              ),
            ),
          const SizedBox(height: AppSpacing.sm),
        ],
      ],
    );
  }
}

class _CompletionToggleButton extends StatelessWidget {
  const _CompletionToggleButton({
    required this.isCompleted,
    required this.onPressed,
  });

  final bool isCompleted;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    if (isCompleted) {
      return OutlinedButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.check_circle, color: AppColors.success),
        label: const Text('Completed · Tap to undo'),
      );
    }
    return FilledButton.tonalIcon(
      onPressed: onPressed,
      icon: const Icon(Icons.radio_button_unchecked),
      label: const Text('Mark step completed'),
    );
  }
}

class _StepMediaSection extends StatelessWidget {
  const _StepMediaSection({required this.media});

  final List<MediaItem> media;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final item in media) ...[
            MediaViewerCard(media: item),
            const SizedBox(height: AppSpacing.md),
          ],
        ],
      ),
    );
  }
}

class _StepNavigationBar extends StatelessWidget {
  const _StepNavigationBar({required this.data});

  final StepDetailData data;

  @override
  Widget build(BuildContext context) {
    final step = data.step;
    final nextLabel = step.nextStepId == null
        ? (data.isCompleted ? 'Finish' : 'Complete')
        : (data.isCompleted ? 'Next step' : 'Complete & Next');

    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.surface,
          border: Border(top: BorderSide(color: context.colors.outline)),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        child: ResponsiveCenter(
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: step.previousStepId == null
                      ? null
                      : () => context.pushReplacement(
                            AppRoutes.stepDetail(
                              step.examinationId,
                              step.previousStepId!,
                            ),
                          ),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Previous'),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () async {
                    final cubit = context.read<StepDetailCubit>();
                    final router = GoRouter.of(context);
                    await cubit.markCompletedIfNeeded();
                    if (step.nextStepId != null) {
                      router.pushReplacement(
                        AppRoutes.stepDetail(
                          step.examinationId,
                          step.nextStepId!,
                        ),
                      );
                    } else if (router.canPop()) {
                      router.pop();
                    }
                  },
                  icon: Icon(
                    step.nextStepId == null ? Icons.check : Icons.arrow_forward,
                  ),
                  iconAlignment: IconAlignment.end,
                  label: Text(nextLabel),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
