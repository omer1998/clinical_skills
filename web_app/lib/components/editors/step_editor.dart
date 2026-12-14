import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../controllers/dashboard_controller.dart';
import '../../models/clinical_models.dart';
import '../common/form_fields.dart';
import 'editor_helpers.dart';
import 'media_list_editor.dart';
import 'string_list_editor.dart';

/// Full editor for every field of an `ExamStep`.
class StepEditor extends StatefulComponent {
  const StepEditor({
    super.key,
    required this.location,
    required this.systemId,
    required this.availableSigns,
    required this.onBack,
    required this.onPrev,
    required this.onNext,
    required this.onChanged,
    required this.onStatus,
  });

  final StepLocation location;
  final String systemId;
  final List<ClinicalSign> availableSigns;
  final VoidCallback onBack;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  final VoidCallback onChanged;
  final void Function(String message) onStatus;

  @override
  State<StepEditor> createState() => _StepEditorState();
}

class _StepEditorState extends State<StepEditor> {
  String _newAbnTitle = '';

  ExamStep get _step => component.location.step;

  List<({String value, String label})> get _signOptions => [
        (value: '', label: '— None —'),
        for (final sign in component.availableSigns)
          (value: sign.id, label: '${sign.name} (${sign.id})'),
      ];

  void _addAbnormality() {
    final title = _newAbnTitle.trim();
    if (title.isEmpty) return;
    _step.abnormal.add(StepAbnormality(title: title));
    setState(() => _newAbnTitle = '');
    component.onChanged();
  }

  @override
  Component build(BuildContext context) {
    final loc = component.location;
    final step = _step;
    return div([
      _buildCoreFields(step),
      div(classes: 'card form-stack', [_buildAbnormalities(step)]),
      div(classes: 'card form-stack', [
        StringListEditor(
          title: 'Common mistakes to avoid',
          items: step.mistakes,
          placeholder: 'Add a common OSCE or bedside mistake...',
          multiline: true,
          onChanged: component.onChanged,
        ),
      ]),
      div(classes: 'card form-stack', [
        MediaListEditor(
          ownerId: step.id,
          folder: component.systemId,
          items: step.media,
          onChanged: component.onChanged,
          onStatus: component.onStatus,
        ),
      ]),
      div(classes: 'step-nav', [
        button(
          classes: 'btn',
          onClick: component.onBack,
          [.text('← Back to examination')],
        ),
        div(classes: 'row-actions', [
          button(
            classes: 'btn',
            disabled: loc.flatIndex == 0,
            onClick: component.onPrev,
            [.text('← Prev step')],
          ),
          button(
            classes: 'btn btn-teal',
            disabled: loc.flatIndex >= loc.totalSteps - 1,
            onClick: component.onNext,
            [.text('Next step →')],
          ),
        ]),
      ]),
    ]);
  }

  Component _buildCoreFields(ExamStep step) {
    final loc = component.location;
    final sectionTrail = loc.sectionPath.map((sec) => sec.title).join(' › ');
    return div(classes: 'card form-stack', [
      div(classes: 'editor-section-head', [
        div([
          div(classes: 'eyebrow', [.text(sectionTrail)]),
          h2([.text(step.title.isEmpty ? 'Untitled step' : step.title)]),
        ]),
        span(classes: 'chip', [.text(step.id)]),
      ]),
      textField(
        labelText: 'Step title',
        value: step.title,
        onChanged: (val) {
          step.title = val;
          component.onChanged();
        },
      ),
      textField(
        labelText: 'Quick cue (one-line summary)',
        value: step.cue,
        placeholder: 'Short recall cue shown on cards',
        onChanged: (val) {
          step.cue = val;
          component.onChanged();
        },
      ),
      textAreaField(
        labelText: 'Technique overview',
        value: step.technique,
        onChanged: (val) {
          step.technique = val;
          component.onChanged();
        },
      ),
      StringListEditor(
        title: 'Numbered technique steps (optional)',
        items: step.techniqueSteps,
        placeholder: 'Add an actionable bedside step...',
        numbered: true,
        multiline: true,
        emptyHint: 'Optional: break the technique into numbered bedside actions.',
        onChanged: component.onChanged,
      ),
      div(classes: 'form-grid-2', [
        textField(
          labelText: 'Patient positioning override',
          value: step.patientPositioning ?? '',
          placeholder: loc.inheritedPatientPositioning ??
              'Leave blank to inherit from section',
          onChanged: (val) {
            step.patientPositioning = nullIfEmpty(val);
            component.onChanged();
          },
        ),
        textField(
          labelText: 'Examiner positioning override',
          value: step.examinerPositioning ?? '',
          placeholder: loc.inheritedExaminerPositioning ??
              'Leave blank to inherit from section',
          onChanged: (val) {
            step.examinerPositioning = nullIfEmpty(val);
            component.onChanged();
          },
        ),
      ]),
      textAreaField(
        labelText: 'Clinical rationale (Why it matters)',
        value: step.rationale ?? '',
        onChanged: (val) {
          step.rationale = nullIfEmpty(val);
          component.onChanged();
        },
      ),
      textAreaField(
        labelText: 'Expected normal finding',
        value: step.normal ?? '',
        rows: 2,
        onChanged: (val) {
          step.normal = nullIfEmpty(val);
          component.onChanged();
        },
      ),
    ]);
  }

  Component _buildAbnormalities(ExamStep step) {
    return div(classes: 'editor-section', [
      label(classes: 'field-label', [
        .text('Abnormal findings (${step.abnormal.length})'),
      ]),
      if (step.abnormal.isEmpty)
        p(classes: 'muted', [.text('No abnormal findings added for this step.')])
      else
        for (final (idx, abn) in step.abnormal.indexed)
          div(classes: 'nested-card', [
            div(classes: 'editor-section-head', [
              strong([.text('${idx + 1}. ${abn.title}')]),
              reorderActions(
                index: idx,
                count: step.abnormal.length,
                deleteLabel: 'Delete',
                onMoveUp: () {
                  moveListItem(step.abnormal, idx, idx - 1);
                  component.onChanged();
                },
                onMoveDown: () {
                  moveListItem(step.abnormal, idx, idx + 1);
                  component.onChanged();
                },
                onDelete: () {
                  step.abnormal.removeAt(idx);
                  component.onChanged();
                },
              ),
            ]),
            div(classes: 'form-grid-2', [
              textField(
                labelText: 'Finding title',
                value: abn.title,
                onChanged: (val) {
                  abn.title = val;
                  component.onChanged();
                },
              ),
              selectField(
                labelText: 'Linked clinical sign',
                value: abn.linkedSignId ?? '',
                options: _signOptions,
                onChanged: (val) {
                  abn.linkedSignId = nullIfEmpty(val);
                  component.onChanged();
                },
              ),
            ]),
            textAreaField(
              labelText: 'How to recognize (features)',
              value: abn.features ?? '',
              rows: 2,
              onChanged: (val) {
                abn.features = nullIfEmpty(val);
                component.onChanged();
              },
            ),
            textAreaField(
              labelText: 'Clinical significance',
              value: abn.significance ?? '',
              rows: 2,
              onChanged: (val) {
                abn.significance = nullIfEmpty(val);
                component.onChanged();
              },
            ),
          ]),
      div(classes: 'add-row', [
        input(
          classes: 'input',
          value: _newAbnTitle,
          attributes: {'placeholder': 'New abnormal finding title...'},
          onInput: (val) => setState(() => _newAbnTitle = val.toString()),
        ),
        button(
          classes: 'btn btn-teal btn-sm',
          onClick: _addAbnormality,
          [.text('+ Add abnormality')],
        ),
      ]),
    ]);
  }
}
