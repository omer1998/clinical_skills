import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/widgets/bullet_list.dart';
import 'package:clinical_examination/core/widgets/content_chips.dart';
import 'package:clinical_examination/core/widgets/info_chip.dart';
import 'package:clinical_examination/core/widgets/labeled_content_block.dart';
import 'package:clinical_examination/core/widgets/responsive_center.dart';
import 'package:clinical_examination/core/widgets/review_status_banner.dart';
import 'package:clinical_examination/features/examination_detail/domain/entities/examination_detail.dart';
import 'package:flutter/material.dart';

/// Focused Overview tab: introduction, purpose, equipment and objectives.
class OverviewTabView extends StatelessWidget {
  const OverviewTabView({
    super.key,
    required this.detail,
    this.onOpenFramework,
  });

  final ExaminationDetail detail;
  final VoidCallback? onOpenFramework;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        ResponsiveCenter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ReviewStatusBanner(status: detail.reviewStatus),
              if (detail.reviewStatus.requiresReviewNotice)
                const SizedBox(height: AppSpacing.lg),
              Text(
                detail.systemName.toUpperCase(),
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colors.secondary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(detail.title, style: context.textTheme.headlineSmall),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                children: [
                  DifficultyChip(difficulty: detail.difficulty),
                  DurationChip(minutes: detail.estimatedMinutes),
                  if (detail.isFocused)
                    const InfoChip(
                      icon: Icons.center_focus_strong_outlined,
                      label: 'Focused examination',
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              ContentParagraph(detail.description),
              const SizedBox(height: AppSpacing.xl),
              LabeledContentBlock(
                title: 'Clinical purpose',
                icon: Icons.track_changes_outlined,
                child: ContentParagraph(detail.clinicalPurpose),
              ),
              if (detail.equipment.isNotEmpty)
                LabeledContentBlock(
                  title: 'Equipment needed',
                  icon: Icons.medical_services_outlined,
                  child: Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final item in detail.equipment)
                        InfoChip(label: item),
                    ],
                  ),
                ),
              if (detail.learningObjectives.isNotEmpty)
                LabeledContentBlock(
                  title: 'Learning objectives',
                  icon: Icons.school_outlined,
                  child: BulletList(
                    items: detail.learningObjectives,
                    icon: Icons.check,
                    iconSize: 16,
                  ),
                ),
              if (detail.stepCount > 0 && onOpenFramework != null)
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: onOpenFramework,
                    icon: const Icon(Icons.account_tree_outlined),
                    label: Text(
                      'Explore examination framework (${detail.stepCount} steps)',
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
