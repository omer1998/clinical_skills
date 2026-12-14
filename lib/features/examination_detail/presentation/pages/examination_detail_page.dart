import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/core/widgets/view_state_view.dart';
import 'package:clinical_examination/features/examination_detail/domain/entities/examination_detail.dart';
import 'package:clinical_examination/features/examination_detail/presentation/cubit/examination_detail_cubit.dart';
import 'package:clinical_examination/features/examination_detail/presentation/widgets/findings_tab_view.dart';
import 'package:clinical_examination/features/examination_detail/presentation/widgets/overview_tab_view.dart';
import 'package:clinical_examination/features/examination_framework/presentation/widgets/framework_tab_view.dart';
import 'package:clinical_examination/features/examination_framework/presentation/widgets/quick_revision_tab_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExaminationDetailPage extends StatefulWidget {
  const ExaminationDetailPage({super.key, required this.examinationId});

  final String examinationId;

  @override
  State<ExaminationDetailPage> createState() => _ExaminationDetailPageState();
}

class _ExaminationDetailPageState extends State<ExaminationDetailPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExaminationDetailCubit, ViewState<ExaminationDetail>>(
      builder: (context, state) {
        final title = switch (state) {
          ViewLoaded(:final data) => data.title,
          _ => 'Examination',
        };

        return Scaffold(
          appBar: AppBar(
            title: Text(title),
            bottom: TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              tabs: const [
                Tab(text: 'Overview'),
                Tab(text: 'Framework'),
                Tab(text: 'Findings'),
                Tab(text: 'Quick Revision'),
              ],
            ),
          ),
          body: ViewStateView<ExaminationDetail>(
            state: state,
            onRetry: () => context
                .read<ExaminationDetailCubit>()
                .load(widget.examinationId),
            builder: (context, detail) => TabBarView(
              controller: _tabController,
              children: [
                OverviewTabView(
                  detail: detail,
                  onOpenFramework: () => _tabController.animateTo(1),
                ),
                FrameworkTabView(
                  examinationId: widget.examinationId,
                  completionSteps: detail.completionSteps,
                ),
                FindingsTabView(detail: detail),
                QuickRevisionTabView(examinationId: widget.examinationId),
              ],
            ),
          ),
        );
      },
    );
  }
}
