import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../controllers/dashboard_controller.dart';
import '../../models/clinical_models.dart';

/// Sticky left hierarchy tree displaying:
/// System -> Examination -> Section / Subsection -> Step.
/// Every level has an independent arrow toggle to expand/collapse freely.
class SystemsSidebar extends StatefulComponent {
  const SystemsSidebar({
    super.key,
    required this.controller,
    required this.activeSystemId,
  });

  final DashboardController controller;
  final String? activeSystemId;

  @override
  State<SystemsSidebar> createState() => _SystemsSidebarState();
}

class _SystemsSidebarState extends State<SystemsSidebar> {
  String _newSystemName = '';
  final Set<String> _expandedSystems = {};
  final Set<String> _expandedExams = {};
  final Set<String> _expandedSections = {};

  String? _lastSyncedSystemId;
  String? _lastSyncedExamId;
  String? _lastSyncedSectionId;
  String? _lastSyncedStepId;

  /// Auto-expands the newly selected path once when navigation changes, while
  /// still letting the user collapse any node manually via its arrow button.
  void _syncExpansionWithNavigation() {
    final ctrl = component.controller;
    final sysId = component.activeSystemId;
    final examId = ctrl.selectedExamId;
    final secId = ctrl.selectedSectionId;
    final stepId = ctrl.selectedStepId;

    if (sysId != null && sysId != _lastSyncedSystemId) {
      _expandedSystems.add(sysId);
      _lastSyncedSystemId = sysId;
    }
    if (examId != null && examId != _lastSyncedExamId) {
      _expandedExams.add(examId);
      _lastSyncedExamId = examId;
    }
    if (secId != null && secId != _lastSyncedSectionId) {
      _expandedSections.add(secId);
      _lastSyncedSectionId = secId;
    }
    if (stepId != null && stepId != _lastSyncedStepId) {
      final loc = ctrl.activeStepLocation;
      if (loc != null) {
        for (final sec in loc.sectionPath) {
          _expandedSections.add(sec.id);
        }
      }
      _lastSyncedStepId = stepId;
    }
  }

  void _toggle(Set<String> target, String id) {
    setState(() {
      if (!target.add(id)) {
        target.remove(id);
      }
    });
  }

  void _submit() {
    component.controller.createSystem(_newSystemName);
    setState(() => _newSystemName = '');
  }

  bool _sectionContainsStep(ExamSection sec, String? stepId) {
    if (stepId == null) return false;
    if (sec.steps.any((step) => step.id == stepId)) return true;
    return sec.subsections.any((sub) => _sectionContainsStep(sub, stepId));
  }

  @override
  Component build(BuildContext context) {
    _syncExpansionWithNavigation();
    final controller = component.controller;

    return aside(classes: 'sidebar-sticky', [
      div(classes: 'card sidebar-card', [
        div(classes: 'editor-section-head', [
          div(classes: 'eyebrow', [.text('Content hierarchy')]),
          button(
            classes: 'btn btn-sm',
            disabled: controller.isReloading,
            onClick: controller.reloadBundles,
            [.text(controller.isReloading ? '...' : '↻')],
          ),
        ]),
        div(classes: 'tree-root', [
          for (final bundle in controller.bundles)
            if (bundle.systems.isNotEmpty) _buildSystemNode(bundle),
        ]),
        div(
          classes: 'form-stack',
          styles: Styles(margin: Spacing.only(top: 14.px)),
          [
            input(
              classes: 'input',
              value: _newSystemName,
              attributes: {'placeholder': 'New system name...'},
              onInput: (val) => setState(() => _newSystemName = val.toString()),
            ),
            button(
              classes: 'btn btn-sm',
              onClick: _submit,
              [.text('+ Add system')],
            ),
          ],
        ),
      ]),
    ]);
  }

  Component _buildSystemNode(ClinicalBundle bundle) {
    final controller = component.controller;
    final system = bundle.systems.first;
    final isActiveSystem = system.id == component.activeSystemId;
    final isDirty = controller.isBundleDirty(bundle.id);
    final hasExams = bundle.examinations.isNotEmpty;
    final isExpanded = _expandedSystems.contains(system.id);

    return div(classes: 'tree-system', [
      div(classes: 'tree-row', [
        if (hasExams)
          button(
            classes: 'tree-toggle',
            attributes: {'title': isExpanded ? 'Collapse' : 'Expand'},
            onClick: () => _toggle(_expandedSystems, system.id),
            [.text(isExpanded ? '▾' : '▸')],
          )
        else
          span(classes: 'tree-toggle-spacer', []),
        button(
          classes: isActiveSystem && controller.selectedExamId == null
              ? 'sidebar-item active'
              : (isActiveSystem ? 'sidebar-item active-branch' : 'sidebar-item'),
          onClick: () {
            _expandedSystems.add(system.id);
            controller.selectSystem(system.id);
          },
          [
            span(classes: 'tree-label', [
              .text(system.name),
              if (isDirty) span(classes: 'dirty-dot', []),
            ]),
            span(classes: 'chip', [.text('v${bundle.version}')]),
          ],
        ),
      ]),
      if (isExpanded && hasExams)
        div(classes: 'tree-branch', [
          for (final exam in bundle.examinations)
            _buildExamNode(system.id, exam),
        ]),
    ]);
  }

  Component _buildExamNode(String systemId, ClinicalExamination exam) {
    final controller = component.controller;
    final isSelectedExam = controller.selectedExamId == exam.id;
    final hasSections = exam.sections.isNotEmpty;
    final isExpanded = _expandedExams.contains(exam.id);
    final isExamHeadActive = isSelectedExam &&
        controller.selectedStepId == null &&
        controller.selectedSectionId == null;

    return div(classes: 'tree-node', [
      div(classes: 'tree-row', [
        if (hasSections)
          button(
            classes: 'tree-toggle',
            attributes: {'title': isExpanded ? 'Collapse' : 'Expand'},
            onClick: () => _toggle(_expandedExams, exam.id),
            [.text(isExpanded ? '▾' : '▸')],
          )
        else
          span(classes: 'tree-toggle-spacer', []),
        button(
          classes: isExamHeadActive
              ? 'tree-btn tree-exam active'
              : (isSelectedExam ? 'tree-btn tree-exam active-branch' : 'tree-btn tree-exam'),
          onClick: () {
            _expandedExams.add(exam.id);
            controller.selectExam(exam.id, systemId: systemId);
          },
          [
            span(classes: 'tree-text', [.text(exam.title)]),
            span(classes: 'tree-count', [.text('${exam.allSteps.length}')]),
          ],
        ),
      ]),
      if (isExpanded && hasSections)
        div(classes: 'tree-branch', [
          for (final (idx, sec) in exam.sections.indexed)
            _buildSectionNode(
              systemId: systemId,
              examId: exam.id,
              section: sec,
              index: idx,
            ),
        ]),
    ]);
  }

  Component _buildSectionNode({
    required String systemId,
    required String examId,
    required ExamSection section,
    required int index,
  }) {
    final controller = component.controller;
    final isSelectedSection = controller.selectedExamId == examId &&
        controller.selectedSectionId == section.id;
    final containsActiveStep = controller.selectedExamId == examId &&
        _sectionContainsStep(section, controller.selectedStepId);
    final hasChildren = section.steps.isNotEmpty || section.subsections.isNotEmpty;
    final isExpanded = _expandedSections.contains(section.id);

    return div(classes: 'tree-node', [
      div(classes: 'tree-row', [
        if (hasChildren)
          button(
            classes: 'tree-toggle',
            attributes: {'title': isExpanded ? 'Collapse' : 'Expand'},
            onClick: () => _toggle(_expandedSections, section.id),
            [.text(isExpanded ? '▾' : '▸')],
          )
        else
          span(classes: 'tree-toggle-spacer', []),
        button(
          classes: isSelectedSection && controller.selectedStepId == null
              ? 'tree-btn tree-section active'
              : (containsActiveStep
                  ? 'tree-btn tree-section active-branch'
                  : 'tree-btn tree-section'),
          onClick: () {
            _expandedSections.add(section.id);
            controller.selectSection(
              systemId: systemId,
              examId: examId,
              sectionId: section.id,
            );
          },
          [
            span(classes: 'tree-text', [
              .text('${index + 1}. ${section.title.isEmpty ? 'Section' : section.title}'),
            ]),
          ],
        ),
      ]),
      if (isExpanded && hasChildren)
        div(classes: 'tree-branch', [
          for (final (sIdx, step) in section.steps.indexed)
            _buildStepNode(
              systemId: systemId,
              examId: examId,
              step: step,
              index: sIdx,
            ),
          for (final (subIdx, sub) in section.subsections.indexed)
            _buildSectionNode(
              systemId: systemId,
              examId: examId,
              section: sub,
              index: subIdx,
            ),
        ]),
    ]);
  }

  Component _buildStepNode({
    required String systemId,
    required String examId,
    required ExamStep step,
    required int index,
  }) {
    final controller = component.controller;
    final isActive = controller.selectedExamId == examId &&
        controller.selectedStepId == step.id;

    return button(
      classes: isActive ? 'tree-btn tree-step active' : 'tree-btn tree-step',
      onClick: () => controller.selectStep(
        systemId: systemId,
        examId: examId,
        stepId: step.id,
      ),
      [
        span(classes: 'tree-step-dot', []),
        span(classes: 'tree-text', [
          .text('${index + 1}. ${step.title.isEmpty ? 'Untitled step' : step.title}'),
        ]),
      ],
    );
  }
}
