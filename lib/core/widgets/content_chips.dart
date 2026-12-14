import 'package:clinical_examination/core/content/content_enums.dart';
import 'package:clinical_examination/core/theme/app_colors.dart';
import 'package:clinical_examination/core/widgets/info_chip.dart';
import 'package:flutter/material.dart';

/// Consistent chip representation of an examination's [Difficulty].
class DifficultyChip extends StatelessWidget {
  const DifficultyChip({super.key, required this.difficulty});

  final Difficulty difficulty;

  @override
  Widget build(BuildContext context) {
    return InfoChip(
      icon: Icons.signal_cellular_alt,
      label: difficulty.label,
      color: switch (difficulty) {
        Difficulty.foundation => AppColors.success,
        Difficulty.intermediate => AppColors.teal,
        Difficulty.advanced => AppColors.warning,
      },
    );
  }
}

/// Chip showing estimated learning time.
class DurationChip extends StatelessWidget {
  const DurationChip({super.key, required this.minutes});

  final int minutes;

  @override
  Widget build(BuildContext context) {
    return InfoChip(icon: Icons.schedule, label: '$minutes min');
  }
}
