import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/content/content_enums.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Visible notice that content has not yet been clinically approved.
class ReviewStatusBanner extends StatelessWidget {
  const ReviewStatusBanner({super.key, required this.status});

  final ReviewStatus status;

  @override
  Widget build(BuildContext context) {
    if (!status.requiresReviewNotice) return const SizedBox.shrink();
    const color = AppColors.warning;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.fact_check_outlined, size: 18, color: color),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              '${status.label}: sample educational content that must be '
              'reviewed by clinical faculty before publication.',
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colors.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
