import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/widgets/bullet_list.dart';
import 'package:clinical_examination/core/widgets/responsive_center.dart';
import 'package:flutter/material.dart';

/// Placeholder for destinations scheduled for a later development stage.
class PlannedFeatureView extends StatelessWidget {
  const PlannedFeatureView({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.plannedCapabilities,
  });

  final IconData icon;
  final String title;
  final String description;
  final List<String> plannedCapabilities;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.xl),
      children: [
        ResponsiveCenter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 40, color: context.colors.secondary),
              const SizedBox(height: AppSpacing.lg),
              Text(title, style: context.textTheme.headlineSmall),
              const SizedBox(height: AppSpacing.sm),
              Text(description, style: context.textTheme.bodyMedium),
              const SizedBox(height: AppSpacing.xl),
              Text('Planned', style: context.textTheme.titleSmall),
              const SizedBox(height: AppSpacing.md),
              BulletList(items: plannedCapabilities),
            ],
          ),
        ),
      ],
    );
  }
}
