import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/content/content_sync_service.dart';
import 'package:clinical_examination/core/di/service_locator.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/routing/app_routes.dart';
import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/core/widgets/app_card.dart';
import 'package:clinical_examination/core/widgets/responsive_center.dart';
import 'package:clinical_examination/core/widgets/section_header.dart';
import 'package:clinical_examination/core/widgets/state_views.dart';
import 'package:clinical_examination/core/widgets/view_state_view.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/examination_query.dart';
import 'package:clinical_examination/features/examination_library/presentation/cubit/library_cubit.dart';
import 'package:clinical_examination/features/examination_library/presentation/widgets/examination_card.dart';
import 'package:clinical_examination/features/examination_library/presentation/widgets/system_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Examination Library')),
      body: BlocBuilder<LibraryCubit, ViewState<LibraryData>>(
        builder: (context, state) {
          return ViewStateView<LibraryData>(
            state: state,
            onRetry: () async {
              await sl<ContentSyncService>().syncFromRemote();
              if (context.mounted) {
                await context.read<LibraryCubit>().load();
              }
            },
            emptyTitle: 'No clinical systems cached yet',
            emptyMessage:
                'Connect to the internet to download clinical examination '
                'modules from Supabase.',
            builder: (context, data) => _buildContent(context, data),
          );
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context, LibraryData data) {
    final cubit = context.read<LibraryCubit>();
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        ResponsiveCenter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SearchControls(
                controller: _searchController,
                query: data.query,
                onTextChanged: cubit.updateSearchText,
                onScopeChanged: cubit.updateScope,
                onClear: () {
                  _searchController.clear();
                  cubit.clearQuery();
                },
              ),
              const SizedBox(height: AppSpacing.xl),
              if (data.query.isActive)
                _SearchResultsSection(
                  data: data,
                  onClear: () {
                    _searchController.clear();
                    cubit.clearQuery();
                  },
                )
              else ...[
                const SectionHeader(
                  title: 'Clinical systems',
                  subtitle:
                      'Select a system to explore comprehensive and focused examinations.',
                ),
                for (final system in data.systems) ...[
                  SystemCard(
                    system: system,
                    onTap: () =>
                        context.push(AppRoutes.systemDetail(system.id)),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                const SizedBox(height: AppSpacing.md),
                const _ClinicalSignsPreviewCard(),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _SearchControls extends StatelessWidget {
  const _SearchControls({
    required this.controller,
    required this.query,
    required this.onTextChanged,
    required this.onScopeChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final ExaminationQuery query;
  final ValueChanged<String> onTextChanged;
  final ValueChanged<ExaminationScope> onScopeChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          onChanged: onTextChanged,
          decoration: InputDecoration(
            hintText: 'Search examinations or systems...',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: query.isActive
                ? IconButton(
                    tooltip: 'Clear search',
                    onPressed: onClear,
                    icon: const Icon(Icons.close),
                  )
                : null,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          children: [
            ChoiceChip(
              label: const Text('All'),
              selected: query.scope == ExaminationScope.all,
              onSelected: (_) => onScopeChanged(ExaminationScope.all),
            ),
            ChoiceChip(
              label: const Text('Ready to study'),
              selected: query.scope == ExaminationScope.ready,
              onSelected: (_) => onScopeChanged(ExaminationScope.ready),
            ),
            ChoiceChip(
              label: const Text('Comprehensive'),
              selected: query.scope == ExaminationScope.comprehensive,
              onSelected: (_) => onScopeChanged(ExaminationScope.comprehensive),
            ),
            ChoiceChip(
              label: const Text('Focused'),
              selected: query.scope == ExaminationScope.focused,
              onSelected: (_) => onScopeChanged(ExaminationScope.focused),
            ),
          ],
        ),
      ],
    );
  }
}

class _SearchResultsSection extends StatelessWidget {
  const _SearchResultsSection({required this.data, required this.onClear});

  final LibraryData data;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    if (data.searchResults.isEmpty) {
      return EmptyView(
        icon: Icons.search_off_outlined,
        title: 'No matching examinations',
        message: 'Try a different keyword or switch back to all examinations.',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Matching examinations (${data.searchResults.length})',
          actionLabel: 'Reset',
          onAction: onClear,
        ),
        for (final exam in data.searchResults) ...[
          ExaminationCard(
            examination: exam,
            showSystemLabel: true,
            onTap: () => context.push(AppRoutes.examinationDetail(exam.id)),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
      ],
    );
  }
}

class _ClinicalSignsPreviewCard extends StatelessWidget {
  const _ClinicalSignsPreviewCard();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () => context.push(AppRoutes.clinicalSigns),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: context.colors.secondary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(
              Icons.biotech_outlined,
              color: context.colors.secondary,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Clinical signs library',
                  style: context.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Browse key physical signs, techniques and linked '
                  'examination modules.',
                  style: context.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Icon(Icons.chevron_right, color: context.colors.onSurfaceVariant),
        ],
      ),
    );
  }
}
