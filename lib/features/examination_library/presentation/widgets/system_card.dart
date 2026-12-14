import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/utils/date_formatter.dart';
import 'package:clinical_examination/core/widgets/app_card.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/clinical_system.dart';
import 'package:clinical_examination/features/examination_library/presentation/widgets/system_icon_mapper.dart';
import 'package:flutter/material.dart';

class SystemCard extends StatelessWidget {
  const SystemCard({
    super.key,
    required this.system,
    required this.onTap,
  });

  final ClinicalSystem system;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final countLabel = system.examinationCount == 1
        ? '1 examination'
        : '${system.examinationCount} examinations';

    return AppCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: context.colors.secondary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(
              iconForClinicalSystem(system.iconKey),
              color: context.colors.secondary,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(system.name, style: context.textTheme.titleMedium),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  system.summary,
                  style: context.textTheme.bodySmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.md,
                  runSpacing: AppSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      countLabel,
                      style: context.textTheme.labelMedium?.copyWith(
                        color: context.colors.secondary,
                      ),
                    ),
                    if (system.lastUpdatedAt != null)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.update,
                            size: 14,
                            color: context.colors.onSurfaceVariant,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Updated ${formatDateTimeShort(system.lastUpdatedAt!)}',
                            style: context.textTheme.labelSmall?.copyWith(
                              color: context.colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Icon(
            Icons.chevron_right,
            color: context.colors.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
