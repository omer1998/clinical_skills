import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../models/clinical_models.dart';
import '../../models/media_collector.dart';
import '../../services/supabase_staff_service.dart';
import '../common/form_fields.dart';
import 'editor_helpers.dart';

/// Recursive editor for an `ExamSection` and its nested `subsections`.
class SectionEditor extends StatefulComponent {
  const SectionEditor({
    super.key,
    required this.section,
    required this.index,
    required this.siblingCount,
    required this.onMoveUp,
    required this.onMoveDown,
    required this.onDelete,
    required this.onSelectStep,
    required this.onChanged,
    required this.onStatus,
    this.depth = 0,
    this.focusedSectionId,
    this.inheritedPatientPositioning,
    this.inheritedExaminerPositioning,
  });

  final ExamSection section;
  final int index;
  final int siblingCount;
  final VoidCallback onMoveUp;
  final VoidCallback onMoveDown;
  final VoidCallback onDelete;
  final void Function(ExamStep step) onSelectStep;
  final VoidCallback onChanged;
  final void Function(String message) onStatus;
  final int depth;
  final String? focusedSectionId;
  final String? inheritedPatientPositioning;
  final String? inheritedExaminerPositioning;

  @override
  State<SectionEditor> createState() => _SectionEditorState();
}

class _SectionEditorState extends State<SectionEditor> {
  String _newStepTitle = '';
  String _newSubsectionTitle = '';

  String? get _effectivePatient =>
      component.section.patientPositioning ??
      component.inheritedPatientPositioning;

  String? get _effectiveExaminer =>
      component.section.examinerPositioning ??
      component.inheritedExaminerPositioning;

  void _addStep() {
    final title = _newStepTitle.trim();
    if (title.isEmpty) return;
    final slug = slugify(title);
    final suffix =
        slug.isEmpty ? '${DateTime.now().millisecondsSinceEpoch}' : slug;
    component.section.steps.add(
      ExamStep(
        id: '${component.section.id}.$suffix',
        title: title,
        cue: '',
        technique: '',
        techniqueSteps: [],
        abnormal: [],
        mistakes: [],
        media: [],
      ),
    );
    setState(() => _newStepTitle = '');
    component.onChanged();
  }

  void _addSubsection() {
    final title = _newSubsectionTitle.trim();
    if (title.isEmpty) return;
    final slug = slugify(title);
    final suffix =
        slug.isEmpty ? '${DateTime.now().millisecondsSinceEpoch}' : slug;
    component.section.subsections.add(
      ExamSection(
        id: '${component.section.id}.$suffix',
        title: title,
        summary: '',
        steps: [],
        subsections: [],
      ),
    );
    setState(() => _newSubsectionTitle = '');
    component.onChanged();
  }

  bool _containsFocused(ExamSection sec, String? targetId) {
    if (targetId == null) return false;
    if (sec.id == targetId) return true;
    return sec.subsections.any((sub) => _containsFocused(sub, targetId));
  }

  @override
  Component build(BuildContext context) {
    final sec = component.section;
    final displayTitle = sec.title.isEmpty ? 'Untitled section' : sec.title;
    final isFocused = component.focusedSectionId == sec.id;
    final shouldOpen = _containsFocused(sec, component.focusedSectionId);
    final baseClass =
        component.depth == 0 ? 'expand-card' : 'expand-card nested-section';

    return details(
      classes: isFocused ? '$baseClass section-focused' : baseClass,
      open: shouldOpen,
      [
        summary([
          span([.text('${component.index + 1}. $displayTitle')]),
          span(classes: 'chips', [
            span(classes: 'chip', [.text('${sec.steps.length} steps')]),
            if (sec.subsections.isNotEmpty)
              span(classes: 'chip chip-teal', [
                .text('${sec.subsections.length} subsections'),
              ]),
          ]),
        ]),
        div(classes: 'form-stack', [
          reorderActions(
            index: component.index,
            count: component.siblingCount,
            deleteLabel: 'Delete section',
            onMoveUp: component.onMoveUp,
            onMoveDown: component.onMoveDown,
            onDelete: component.onDelete,
          ),
          div(classes: 'form-grid-2', [
            textField(
              labelText: 'Section title',
              value: sec.title,
              onChanged: (val) {
                sec.title = val;
                component.onChanged();
              },
            ),
            textField(
              labelText: 'Summary',
              value: sec.summary,
              onChanged: (val) {
                sec.summary = val;
                component.onChanged();
              },
            ),
          ]),
          div(classes: 'form-grid-2', [
            textField(
              labelText: 'Inherited patient positioning (optional)',
              value: sec.patientPositioning ?? '',
              placeholder: 'Applies to all steps in section',
              onChanged: (val) {
                sec.patientPositioning = nullIfEmpty(val);
                component.onChanged();
              },
            ),
            textField(
              labelText: 'Inherited examiner positioning (optional)',
              value: sec.examinerPositioning ?? '',
              placeholder: 'Applies to all steps in section',
              onChanged: (val) {
                sec.examinerPositioning = nullIfEmpty(val);
                component.onChanged();
              },
            ),
          ]),
          _buildStepsSection(sec),
          if (component.depth < 2) _buildSubsections(sec),
        ]),
      ],
    );
  }

  Future<void> _deleteStep(ExamSection sec, int idx) async {
    final step = sec.steps[idx];
    final error = await SupabaseStaffService.instance.deleteMediaItems(
      MediaCollector.fromStep(step),
    );
    if (error != null) {
      component.onStatus(error);
      return;
    }
    sec.steps.removeAt(idx);
    component.onStatus('Deleted step "${step.title}" and its uploaded media.');
    component.onChanged();
  }

  Future<void> _deleteSubsection(ExamSection sec, int subIdx) async {
    final sub = sec.subsections[subIdx];
    final error = await SupabaseStaffService.instance.deleteMediaItems(
      MediaCollector.fromSection(sub),
    );
    if (error != null) {
      component.onStatus(error);
      return;
    }
    sec.subsections.removeAt(subIdx);
    component.onStatus(
      'Deleted subsection "${sub.title}" and its uploaded media.',
    );
    component.onChanged();
  }

  Component _buildStepsSection(ExamSection sec) {
    return div(classes: 'editor-section', [
      label(classes: 'field-label', [
        .text('Steps in this section (${sec.steps.length})'),
      ]),
      for (final (idx, step) in sec.steps.indexed)
        div(classes: 'step-row-card', [
          div(classes: 'step-row-info', [
            strong([.text('${idx + 1}. ${step.title}')]),
            if (step.cue.isNotEmpty) div(classes: 'muted', [.text(step.cue)]),
            div(classes: 'chips', [
              if (step.abnormal.isNotEmpty)
                span(classes: 'chip', [.text('${step.abnormal.length} abnormal')]),
              if (step.media.isNotEmpty)
                span(classes: 'chip chip-teal', [.text('${step.media.length} media')]),
            ]),
          ]),
          reorderActions(
            index: idx,
            count: sec.steps.length,
            onMoveUp: () {
              moveListItem(sec.steps, idx, idx - 1);
              component.onChanged();
            },
            onMoveDown: () {
              moveListItem(sec.steps, idx, idx + 1);
              component.onChanged();
            },
            onDelete: () => _deleteStep(sec, idx),
            extra: [
              button(
                classes: 'btn btn-sm btn-teal',
                onClick: () => component.onSelectStep(step),
                [.text('Edit step →')],
              ),
            ],
          ),
        ]),
      div(classes: 'add-row', [
        input(
          classes: 'input',
          value: _newStepTitle,
          attributes: {'placeholder': 'New step title...'},
          onInput: (val) => setState(() => _newStepTitle = val.toString()),
        ),
        button(
          classes: 'btn btn-teal btn-sm',
          onClick: _addStep,
          [.text('+ Add step')],
        ),
      ]),
    ]);
  }

  Component _buildSubsections(ExamSection sec) {
    return div(classes: 'editor-section', [
      label(classes: 'field-label', [
        .text('Subsections (${sec.subsections.length})'),
      ]),
      for (final (subIdx, sub) in sec.subsections.indexed)
        SectionEditor(
          section: sub,
          index: subIdx,
          siblingCount: sec.subsections.length,
          depth: component.depth + 1,
          focusedSectionId: component.focusedSectionId,
          inheritedPatientPositioning: _effectivePatient,
          inheritedExaminerPositioning: _effectiveExaminer,
          onMoveUp: () {
            moveListItem(sec.subsections, subIdx, subIdx - 1);
            component.onChanged();
          },
          onMoveDown: () {
            moveListItem(sec.subsections, subIdx, subIdx + 1);
            component.onChanged();
          },
          onDelete: () => _deleteSubsection(sec, subIdx),
          onSelectStep: component.onSelectStep,
          onChanged: component.onChanged,
          onStatus: component.onStatus,
        ),
      div(classes: 'add-row', [
        input(
          classes: 'input',
          value: _newSubsectionTitle,
          attributes: {'placeholder': 'New subsection title...'},
          onInput: (val) =>
              setState(() => _newSubsectionTitle = val.toString()),
        ),
        button(
          classes: 'btn btn-sm',
          onClick: _addSubsection,
          [.text('+ Add subsection')],
        ),
      ]),
    ]);
  }
}
