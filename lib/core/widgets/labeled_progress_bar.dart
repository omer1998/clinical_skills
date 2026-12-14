import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

/// Labelled linear progress indicator with a numeric summary.
class LabeledProgressBar extends StatelessWidget {
  const LabeledProgressBar({
    super.key,
    required this.value,
    required this.label,
    this.trailing,
  });

  /// Progress between 0 and 1.
  final double value;
  final String label;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: context.textTheme.bodySmall)),
            if (trailing != null)
              Text(trailing!, style: context.textTheme.labelMedium),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          child: LinearProgressIndicator(
            value: value.clamp(0, 1),
            minHeight: 6,
            color: context.colors.secondary,
            backgroundColor: context.colors.surfaceContainerLow,
          ),
        ),
      ],
    );
  }
}
