import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/routing/app_routes.dart';
import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/core/theme/app_colors.dart';
import 'package:clinical_examination/core/widgets/app_card.dart';
import 'package:clinical_examination/core/widgets/bullet_list.dart';
import 'package:clinical_examination/core/widgets/labeled_content_block.dart';
import 'package:clinical_examination/core/widgets/media/media_viewer_card.dart';
import 'package:clinical_examination/core/widgets/responsive_center.dart';
import 'package:clinical_examination/core/widgets/review_status_banner.dart';
import 'package:clinical_examination/core/widgets/view_state_view.dart';
import 'package:clinical_examination/features/clinical_signs/domain/entities/clinical_sign.dart';
import 'package:clinical_examination/features/clinical_signs/presentation/cubit/clinical_sign_detail_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ClinicalSignDetailPage extends StatelessWidget {
  const ClinicalSignDetailPage({super.key, required this.signId});

  final String signId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ClinicalSignDetailCubit, ViewState<ClinicalSignDetail>>(
      builder: (context, state) {
        final title = switch (state) {
          ViewLoaded(:final data) => data.name,
          _ => 'Clinical sign',
        };
        return Scaffold(
          appBar: AppBar(title: Text(title)),
          body: ViewStateView<ClinicalSignDetail>(
            state: state,
            onRetry: () =>
                context.read<ClinicalSignDetailCubit>().load(signId),
            builder: (context, sign) => ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                ResponsiveCenter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ReviewStatusBanner(status: sign.reviewStatus),
                      if (sign.reviewStatus.requiresReviewNotice)
                        const SizedBox(height: AppSpacing.lg),
                      Text(
                        sign.systemName.toUpperCase(),
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colors.secondary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(sign.name, style: context.textTheme.headlineSmall),
                      const SizedBox(height: AppSpacing.lg),
                      if (sign.media.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.xl),
                          child: Column(
                            children: [
                              for (final item in sign.media) ...[
                                MediaViewerCard(media: item),
                                const SizedBox(height: AppSpacing.md),
                              ],
                            ],
                          ),
                        ),
                      ContentParagraph(sign.definition),
                      const SizedBox(height: AppSpacing.xl),
                      LabeledContentBlock(
                        title: 'How to identify it',
                        icon: Icons.visibility_outlined,
                        child: ContentParagraph(sign.howToIdentify),
                      ),
                      LabeledContentBlock(
                        title: 'Examination technique',
                        icon: Icons.pan_tool_alt_outlined,
                        child: ContentParagraph(sign.examinationTechnique),
                      ),
                      if (sign.normalVsAbnormal != null)
                        LabeledContentBlock(
                          title: 'Normal vs abnormal',
                          icon: Icons.compare_arrows_outlined,
                          accentColor: AppColors.success,
                          child: AppCard(
                            child: ContentParagraph(sign.normalVsAbnormal!),
                          ),
                        ),
                      LabeledContentBlock(
                        title: 'Clinical significance',
                        icon: Icons.lightbulb_outline,
                        child: ContentParagraph(sign.clinicalSignificance),
                      ),
                      if (sign.commonAssociations.isNotEmpty)
                        LabeledContentBlock(
                          title: 'Common associations',
                          icon: Icons.hub_outlined,
                          accentColor: AppColors.warning,
                          child: BulletList(
                            items: sign.commonAssociations,
                            iconColor: AppColors.warning,
                          ),
                        ),
                      if (sign.linkedExaminations.isNotEmpty)
                        LabeledContentBlock(
                          title: 'Assessed in examinations',
                          icon: Icons.menu_book_outlined,
                          child: Column(
                            children: [
                              for (final exam in sign.linkedExaminations) ...[
                                AppCard(
                                  onTap: () => context.push(
                                    AppRoutes.examinationDetail(exam.id),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.lg,
                                    vertical: AppSpacing.md,
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              exam.title,
                                              style:
                                                  context.textTheme.titleSmall,
                                            ),
                                            Text(
                                              exam.systemName,
                                              style:
                                                  context.textTheme.bodySmall,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Icon(Icons.chevron_right),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.sm),
                              ],
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
