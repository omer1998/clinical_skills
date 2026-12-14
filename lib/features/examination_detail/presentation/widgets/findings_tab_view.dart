import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/routing/app_routes.dart';
import 'package:clinical_examination/core/theme/app_colors.dart';
import 'package:clinical_examination/core/widgets/app_card.dart';
import 'package:clinical_examination/core/widgets/responsive_center.dart';
import 'package:clinical_examination/core/widgets/state_views.dart';
import 'package:clinical_examination/features/examination_detail/domain/entities/examination_detail.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Dedicated tab for clinical interpretation: normal vs abnormal findings
/// with direct links into the Clinical Signs Library.
class FindingsTabView extends StatelessWidget {
  const FindingsTabView({super.key, required this.detail});

  final ExaminationDetail detail;

  @override
  Widget build(BuildContext context) {
    if (detail.interpretationFindings.isEmpty) {
      return const EmptyView(
        icon: Icons.insights_outlined,
        title: 'Clinical findings pending',
        message:
            'Normal and abnormal clinical findings for this module have not '
            'been authored yet.',
      );
    }

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        ResponsiveCenter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (detail.normalFindings.isNotEmpty) ...[
                _FindingGroupCard(
                  heading: 'Expected normal findings',
                  accent: AppColors.success,
                  findings: detail.normalFindings,
                ),
                const SizedBox(height: AppSpacing.md),
              ],
              if (detail.abnormalFindings.isNotEmpty)
                _FindingGroupCard(
                  heading: 'Relevant abnormal findings',
                  accent: AppColors.warning,
                  findings: detail.abnormalFindings,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FindingGroupCard extends StatelessWidget {
  const _FindingGroupCard({
    required this.heading,
    required this.accent,
    required this.findings,
  });

  final String heading;
  final Color accent;
  final List<InterpretationFinding> findings;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: accent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(heading, style: context.textTheme.titleSmall),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          for (final (index, item) in findings.indexed) ...[
            Text(item.finding, style: context.textTheme.titleSmall),
            const SizedBox(height: AppSpacing.xs),
            Text(item.significance, style: context.textTheme.bodyMedium),
            if (item.linkedSignId != null) ...[
              const SizedBox(height: AppSpacing.sm),
              ActionChip(
                avatar: Icon(
                  Icons.biotech_outlined,
                  size: 16,
                  color: context.colors.secondary,
                ),
                label: const Text('View clinical sign'),
                onPressed: () => context.push(
                  AppRoutes.clinicalSignDetail(item.linkedSignId!),
                ),
              ),
            ],
            if (index < findings.length - 1)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                child: Divider(),
              ),
          ],
        ],
      ),
    );
  }
}
