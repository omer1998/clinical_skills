import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/content/models/media_item.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/widgets/app_card.dart';
import 'package:flutter/material.dart';

/// Step-by-step interactive visual guide with slide navigation.
class InteractiveGuideCard extends StatefulWidget {
  const InteractiveGuideCard({super.key, required this.media});

  final MediaItem media;

  @override
  State<InteractiveGuideCard> createState() => _InteractiveGuideCardState();
}

class _InteractiveGuideCardState extends State<InteractiveGuideCard> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final steps = widget.media.guideSteps;
    final total = steps.length;

    return AppCard(
      color: context.colors.surfaceContainerLow,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.touch_app_outlined,
                size: 18,
                color: context.colors.secondary,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  widget.media.title,
                  style: context.textTheme.titleSmall,
                ),
              ),
              Text(
                '${_index + 1} / $total',
                style: context.textTheme.labelMedium?.copyWith(
                  color: context.colors.secondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: context.colors.surface,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: context.colors.outline),
            ),
            child: Text(steps[_index], style: context.textTheme.bodyLarge),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: _index > 0 ? () => setState(() => _index--) : null,
                icon: const Icon(Icons.arrow_back, size: 16),
                label: const Text('Back'),
              ),
              const Spacer(),
              Row(
                children: [
                  for (var i = 0; i < total; i++)
                    Container(
                      width: i == _index ? 16 : 6,
                      height: 6,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        color: i == _index
                            ? context.colors.secondary
                            : context.colors.outline,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                ],
              ),
              const Spacer(),
              FilledButton.tonalIcon(
                onPressed:
                    _index < total - 1 ? () => setState(() => _index++) : null,
                icon: const Icon(Icons.arrow_forward, size: 16),
                iconAlignment: IconAlignment.end,
                label: const Text('Next'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
