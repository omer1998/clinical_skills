import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Numbered badge identifying a top-level examination section.
///
/// The same [sectionIndex] always yields the same colour, so a section is
/// recognisable across the framework, revision and step screens.
class SectionIndexBadge extends StatelessWidget {
  const SectionIndexBadge({
    super.key,
    required this.sectionIndex,
    this.label,
    this.size = 32,
  });

  /// Zero-based index of the top-level section.
  final int sectionIndex;

  /// Optional text; defaults to the one-based section number.
  final String? label;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.sectionColor(sectionIndex);
    return SizedBox(
      width: size,
      height: size,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Center(
          child: Text(
            label ?? '${sectionIndex + 1}',
            style: context.textTheme.labelLarge?.copyWith(color: color),
          ),
        ),
      ),
    );
  }
}
