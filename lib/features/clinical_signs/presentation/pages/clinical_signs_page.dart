import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:clinical_examination/core/extensions/context_extensions.dart';
import 'package:clinical_examination/core/routing/app_routes.dart';
import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/core/widgets/app_card.dart';
import 'package:clinical_examination/core/widgets/responsive_center.dart';
import 'package:clinical_examination/core/widgets/state_views.dart';
import 'package:clinical_examination/core/widgets/view_state_view.dart';
import 'package:clinical_examination/features/clinical_signs/presentation/cubit/clinical_signs_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ClinicalSignsPage extends StatefulWidget {
  const ClinicalSignsPage({super.key});

  @override
  State<ClinicalSignsPage> createState() => _ClinicalSignsPageState();
}

class _ClinicalSignsPageState extends State<ClinicalSignsPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Clinical Signs Library')),
      body: BlocBuilder<ClinicalSignsCubit, ViewState<ClinicalSignsListData>>(
        builder: (context, state) {
          return ViewStateView<ClinicalSignsListData>(
            state: state,
            onRetry: () => context.read<ClinicalSignsCubit>().load(),
            emptyIcon: Icons.biotech_outlined,
            emptyTitle: 'No clinical signs available',
            emptyMessage:
                'Clinical signs will appear here once their system bundle is '
                'authored.',
            builder: (context, data) => ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                ResponsiveCenter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: _searchController,
                        onChanged:
                            context.read<ClinicalSignsCubit>().updateSearch,
                        decoration: InputDecoration(
                          hintText: 'Search clinical signs...',
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: data.searchQuery.isNotEmpty
                              ? IconButton(
                                  tooltip: 'Clear search',
                                  onPressed: () {
                                    _searchController.clear();
                                    context
                                        .read<ClinicalSignsCubit>()
                                        .updateSearch('');
                                  },
                                  icon: const Icon(Icons.close),
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      if (data.signs.isEmpty)
                        const EmptyView(
                          icon: Icons.search_off_outlined,
                          title: 'No matching signs',
                          message: 'Try a different clinical sign or keyword.',
                        )
                      else
                        for (final sign in data.signs) ...[
                          AppCard(
                            onTap: () => context.push(
                              AppRoutes.clinicalSignDetail(sign.id),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        sign.systemName.toUpperCase(),
                                        style: context.textTheme.labelSmall
                                            ?.copyWith(
                                          color: context.colors.secondary,
                                        ),
                                      ),
                                      const SizedBox(height: AppSpacing.xs),
                                      Text(
                                        sign.name,
                                        style: context.textTheme.titleMedium,
                                      ),
                                      const SizedBox(height: AppSpacing.xs),
                                      Text(
                                        sign.definition,
                                        style: context.textTheme.bodyMedium,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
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
                          ),
                          const SizedBox(height: AppSpacing.md),
                        ],
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
