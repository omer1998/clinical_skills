import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../controllers/dashboard_controller.dart';
import '../../models/clinical_models.dart';
import '../common/form_fields.dart';
import '../editors/exam_editor.dart';

/// Displays the examinations list for a bundle (add, reorder, delete) or
/// opens `ExamEditor` when an examination is selected.
class ExamsListPanel extends StatefulComponent {
  const ExamsListPanel({
    super.key,
    required this.controller,
    required this.bundle,
  });

  final DashboardController controller;
  final ClinicalBundle bundle;

  @override
  State<ExamsListPanel> createState() => _ExamsListPanelState();
}

class _ExamsListPanelState extends State<ExamsListPanel> {
  String _newExamTitle = '';

  void _addExam() {
    component.controller.addExamination(component.bundle, _newExamTitle);
    setState(() => _newExamTitle = '');
  }

  @override
  Component build(BuildContext context) {
    final controller = component.controller;
    final bundle = component.bundle;
    final selectedExam = controller.selectedExamId == null
        ? null
        : bundle.examinations
            .where((exam) => exam.id == controller.selectedExamId)
            .firstOrNull;

    if (selectedExam != null) {
      return ExamEditor(
        controller: controller,
        bundle: bundle,
        exam: selectedExam,
        onDelete: () => controller.deleteExamination(bundle, selectedExam),
        onChanged: () => controller.markDirty(bundle),
        onStatus: controller.setStatus,
      );
    }

    return div([
      div(classes: 'card', [
        div(classes: 'add-row', [
          input(
            classes: 'input',
            value: _newExamTitle,
            attributes: {'placeholder': 'New examination title...'},
            onInput: (val) => setState(() => _newExamTitle = val.toString()),
          ),
          button(
            classes: 'btn btn-teal',
            onClick: _addExam,
            [.text('+ Add examination')],
          ),
        ]),
      ]),
      if (bundle.examinations.isEmpty)
        div(classes: 'card', [
          p(classes: 'muted', [.text('No examinations in this system yet.')]),
        ])
      else
        for (final (idx, exam) in bundle.examinations.indexed)
          _buildExamCard(idx, exam),
    ]);
  }

  Component _buildExamCard(int idx, ClinicalExamination exam) {
    final controller = component.controller;
    final bundle = component.bundle;

    return div(classes: 'card', [
      div(classes: 'editor-section-head', [
        div([
          h3([.text(exam.title)]),
          if (exam.description.isNotEmpty)
            p(classes: 'muted', [.text(exam.description)]),
          div(classes: 'chips', [
            span(classes: 'chip', [.text(exam.difficulty)]),
            span(classes: 'chip', [.text('${exam.estimatedMinutes} min')]),
            span(classes: 'chip', [.text('${exam.sections.length} sections')]),
            span(classes: 'chip chip-teal', [
              .text('${exam.allSteps.length} steps'),
            ]),
            if (exam.isFocused)
              span(classes: 'chip chip-teal', [.text('Focused')]),
            span(
              classes: exam.reviewStatus == 'approved'
                  ? 'chip chip-green'
                  : 'chip chip-warn',
              [.text(exam.reviewStatus)],
            ),
          ]),
        ]),
        reorderActions(
          index: idx,
          count: bundle.examinations.length,
          onMoveUp: () => controller.reorderExamination(bundle, idx, idx - 1),
          onMoveDown: () => controller.reorderExamination(bundle, idx, idx + 1),
          onDelete: () => controller.deleteExamination(bundle, exam),
          extra: [
            button(
              classes: 'btn btn-sm btn-teal',
              onClick: () => controller.selectExam(exam.id),
              [.text('Edit →')],
            ),
          ],
        ),
      ]),
    ]);
  }
}
