import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/routing/app_routes.dart';
import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/core/utils/date_formatter.dart';
import 'package:clinical_examination/core/widgets/responsive_center.dart';
import 'package:clinical_examination/core/widgets/section_header.dart';
import 'package:clinical_examination/core/widgets/view_state_view.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/system_catalogue.dart';
import 'package:clinical_examination/features/examination_library/presentation/cubit/system_detail_cubit.dart';
import 'package:clinical_examination/features/examination_library/presentation/widgets/examination_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SystemDetailPage extends StatelessWidget {
  const SystemDetailPage({super.key, required this.systemId});

  final String systemId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SystemDetailCubit, ViewState<SystemCatalogue>>(
      builder: (context, state) {
        final title = switch (state) {
          ViewLoaded(:final data) => data.system.name,
          _ => 'Clinical system',
        };
        return Scaffold(
          appBar: AppBar(title: Text(title)),
          body: ViewStateView<SystemCatalogue>(
            state: state,
            onRetry: () => context.read<SystemDetailCubit>().load(systemId),
            builder: (context, catalogue) => _buildContent(context, catalogue),
          ),
        );
      },
    );
  }

  Widget _buildContent(BuildContext context, SystemCatalogue catalogue) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        ResponsiveCenter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                catalogue.system.summary,
                style: context.textTheme.bodyLarge,
              ),
              if (catalogue.system.lastUpdatedAt != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Icon(
                      Icons.update,
                      size: 16,
                      color: context.colors.secondary,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      'Last updated: '
                      '${formatDateTimeShort(catalogue.system.lastUpdatedAt!)}',
                      style: context.textTheme.labelMedium?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: AppSpacing.xl),
              if (catalogue.comprehensiveExaminations.isNotEmpty) ...[
                const SectionHeader(
                  title: 'Comprehensive examinations',
                  subtitle: 'Full structured system examinations.',
                ),
                for (final exam in catalogue.comprehensiveExaminations) ...[
                  ExaminationCard(
                    examination: exam,
                    onTap: () =>
                        context.push(AppRoutes.examinationDetail(exam.id)),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                const SizedBox(height: AppSpacing.md),
              ],
              if (catalogue.focusedExaminations.isNotEmpty) ...[
                const SectionHeader(
                  title: 'Focused examinations',
                  subtitle: 'Targeted assessments linked to this system.',
                ),
                for (final exam in catalogue.focusedExaminations) ...[
                  ExaminationCard(
                    examination: exam,
                    onTap: () =>
                        context.push(AppRoutes.examinationDetail(exam.id)),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
              ],
            ],
          ),
        ),
      ],
    );
  }
}
