import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/widgets/app_card.dart';
import 'package:clinical_examination/core/widgets/content_chips.dart';
import 'package:clinical_examination/core/widgets/info_chip.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/examination_summary.dart';
import 'package:flutter/material.dart';

class ExaminationCard extends StatelessWidget {
  const ExaminationCard({
    super.key,
    required this.examination,
    required this.onTap,
    this.showSystemLabel = false,
  });

  final ExaminationSummary examination;
  final VoidCallback onTap;
  final bool showSystemLabel;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showSystemLabel) ...[
            Text(
              examination.systemName.toUpperCase(),
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colors.secondary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  examination.title,
                  style: context.textTheme.titleMedium,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Icon(
                Icons.chevron_right,
                color: context.colors.onSurfaceVariant,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            examination.description,
            style: context.textTheme.bodyMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              DifficultyChip(difficulty: examination.difficulty),
              DurationChip(minutes: examination.estimatedMinutes),
              if (examination.isFocused)
                const InfoChip(
                  icon: Icons.center_focus_strong_outlined,
                  label: 'Focused',
                ),
              if (examination.hasDetailedContent)
                InfoChip(
                  icon: Icons.layers_outlined,
                  label: '${examination.stepCount} steps',
                  color: context.colors.primary,
                )
              else
                const InfoChip(
                  icon: Icons.edit_note_outlined,
                  label: 'Overview only',
                ),
            ],
          ),
        ],
      ),
    );
  }
}
