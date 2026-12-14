import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/dashboard/breadcrumb_bar.dart';
import '../components/dashboard/exams_list_panel.dart';
import '../components/dashboard/json_export_panel.dart';
import '../components/dashboard/systems_sidebar.dart';
import '../components/dashboard/workspace_header.dart';
import '../components/editors/sign_editor.dart';
import '../components/editors/system_editor.dart';
import '../controllers/dashboard_controller.dart';
import '../models/clinical_models.dart';

/// Thin layout shell for the Staff Dashboard. All state mutations live in
/// `DashboardController`, and each workspace area lives in its own panel.
class DashboardPage extends StatefulComponent {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final _controller = DashboardController();

  void _onUpdate() => setState(() {});

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onUpdate);
  }

  @override
  void dispose() {
    _controller.removeListener(_onUpdate);
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    final activeBundle = _controller.activeBundle;
    final activeSystemId = _controller.activeSystemId;
    final status = _controller.status;

    return div(classes: 'container-wide', [
      if (status != null)
        div(
          classes:
              status.isError ? 'banner-warn banner-error' : 'banner-success',
          [.text(status.message)],
        ),
      div(classes: 'dashboard-layout', [
        SystemsSidebar(
          controller: _controller,
          activeSystemId: activeSystemId,
        ),
        if (activeBundle == null || activeSystemId == null)
          div(classes: 'card', [
            p(classes: 'muted', [.text('No clinical bundles loaded.')]),
          ])
        else
          div(classes: 'workspace-main', [
            WorkspaceHeader(controller: _controller, bundle: activeBundle),
            _buildTabBar(activeBundle),
            if (_controller.activeTab == DashboardTab.exams &&
                _controller.activeExam != null)
              BreadcrumbBar(controller: _controller, bundle: activeBundle),
            _buildActivePanel(activeBundle, activeSystemId),
          ]),
      ]),
    ]);
  }

  Component _buildTabBar(ClinicalBundle bundle) {
    final tabs = [
      (DashboardTab.exams, 'Examinations (${bundle.examinations.length})'),
      (DashboardTab.signs, 'Clinical Signs (${bundle.clinicalSigns.length})'),
      (DashboardTab.system, 'System Details'),
      (DashboardTab.json, 'Export JSON'),
    ];

    return div(classes: 'tabs', [
      for (final (tab, title) in tabs)
        button(
          classes: _controller.activeTab == tab ? 'tab active' : 'tab',
          onClick: () => _controller.selectTab(tab),
          [.text(title)],
        ),
    ]);
  }

  Component _buildActivePanel(ClinicalBundle bundle, String systemId) {
    return switch (_controller.activeTab) {
      DashboardTab.exams => ExamsListPanel(
          controller: _controller,
          bundle: bundle,
        ),
      DashboardTab.signs => SignEditor(
          bundle: bundle,
          systemId: systemId,
          onChanged: () => _controller.markDirty(bundle),
          onStatus: _controller.setStatus,
        ),
      DashboardTab.system => SystemEditor(
          bundle: bundle,
          onChanged: () => _controller.markDirty(bundle),
        ),
      DashboardTab.json => JsonExportPanel(
          bundle: bundle,
          systemId: systemId,
          onStatus: _controller.setStatus,
        ),
    };
  }
}
