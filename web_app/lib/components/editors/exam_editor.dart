import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../controllers/dashboard_controller.dart';
import '../../models/clinical_models.dart';
import '../../models/media_collector.dart';
import '../../services/supabase_staff_service.dart';
import '../common/form_fields.dart';
import 'editor_helpers.dart';
import 'section_editor.dart';
import 'step_editor.dart';
import 'string_list_editor.dart';

enum _ExamSubTab { overview, framework, findings, completion }

/// Full 4-tab editor for a `ClinicalExamination`:
/// Overview & Setup | Framework & Steps | Findings | Completion.
class ExamEditor extends StatefulComponent {
  const ExamEditor({
    super.key,
    required this.controller,
    required this.bundle,
    required this.exam,
    required this.onDelete,
    required this.onChanged,
    required this.onStatus,
  });

  final DashboardController controller;
  final ClinicalBundle bundle;
  final ClinicalExamination exam;
  final VoidCallback onDelete;
  final VoidCallback onChanged;
  final void Function(String message) onStatus;

  @override
  State<ExamEditor> createState() => _ExamEditorState();
}

class _ExamEditorState extends State<ExamEditor> {
  _ExamSubTab _subTab = _ExamSubTab.overview;
  String _newSectionTitle = '';
  String _newFindingText = '';

  List<({String value, String label})> get _signOptions => [
        (value: '', label: '— None —'),
        for (final sign in component.bundle.clinicalSigns)
          (value: sign.id, label: '${sign.name} (${sign.id})'),
      ];

  void _addSection() {
    final title = _newSectionTitle.trim();
    if (title.isEmpty) return;
    final slug = slugify(title);
    final suffix =
        slug.isEmpty ? '${DateTime.now().millisecondsSinceEpoch}' : slug;
    component.exam.sections.add(
      ExamSection(
        id: '${component.exam.id}.$suffix',
        title: title,
        summary: '',
        steps: [],
        subsections: [],
      ),
    );
    setState(() => _newSectionTitle = '');
    component.onChanged();
  }

  void _addFinding() {
    final text = _newFindingText.trim();
    if (text.isEmpty) return;
    component.exam.interpretation.add(
      ExamFinding(
        id: '${component.exam.id}.find.${DateTime.now().millisecondsSinceEpoch}',
        finding: text,
        category: 'abnormal',
        significance: '',
      ),
    );
    setState(() => _newFindingText = '');
    component.onChanged();
  }

  @override
  Component build(BuildContext context) {
    final controller = component.controller;
    final stepLoc = controller.activeStepLocation;
    if (stepLoc != null) {
      return StepEditor(
        location: stepLoc,
        systemId: component.exam.systemId,
        availableSigns: component.bundle.clinicalSigns,
        onBack: controller.navigateBack,
        onPrev: () => controller.selectAdjacentStep(-1),
        onNext: () => controller.selectAdjacentStep(1),
        onChanged: component.onChanged,
        onStatus: component.onStatus,
      );
    }

    // If a section was selected from the sidebar or breadcrumb, show Framework.
    final effectiveTab = controller.selectedSectionId != null
        ? _ExamSubTab.framework
        : _subTab;

    final exam = component.exam;
    final tabs = [
      (_ExamSubTab.overview, 'Overview & Setup'),
      (
        _ExamSubTab.framework,
        'Framework (${exam.sections.length} · ${exam.allSteps.length} steps)',
      ),
      (_ExamSubTab.findings, 'Findings (${exam.interpretation.length})'),
      (_ExamSubTab.completion, 'Completion (${exam.completionSteps.length})'),
    ];

    return div([
      div(classes: 'editor-section-head', [
        div([
          div(classes: 'eyebrow', [.text(exam.id)]),
          h2([.text(exam.title)]),
        ]),
        button(
          classes: 'btn btn-sm btn-danger',
          onClick: component.onDelete,
          [.text('Delete examination')],
        ),
      ]),
      div(classes: 'sub-tabs', [
        for (final (tab, title) in tabs)
          button(
            classes: effectiveTab == tab ? 'tab active' : 'tab',
            onClick: () {
              controller.selectedSectionId = null;
              setState(() => _subTab = tab);
            },
            [.text(title)],
          ),
      ]),
      switch (effectiveTab) {
        _ExamSubTab.overview => _buildOverviewTab(exam),
        _ExamSubTab.framework => _buildFrameworkTab(exam),
        _ExamSubTab.findings => _buildFindingsTab(exam),
        _ExamSubTab.completion => _buildCompletionTab(exam),
      },
    ]);
  }

  Component _buildOverviewTab(ClinicalExamination exam) {
    return div([
      div(classes: 'card form-stack', [
        h3([.text('Examination metadata')]),
        textField(
          labelText: 'Title',
          value: exam.title,
          onChanged: (val) {
            exam.title = val;
            component.onChanged();
          },
        ),
        textAreaField(
          labelText: 'Description',
          value: exam.description,
          onChanged: (val) {
            exam.description = val;
            component.onChanged();
          },
        ),
        textAreaField(
          labelText: 'Clinical purpose',
          value: exam.clinicalPurpose,
          onChanged: (val) {
            exam.clinicalPurpose = val;
            component.onChanged();
          },
        ),
        div(classes: 'form-grid-3', [
          textField(
            labelText: 'Estimated minutes',
            type: InputType.number,
            value: '${exam.estimatedMinutes}',
            onChanged: (val) {
              final mins = int.tryParse(val);
              if (mins != null && mins > 0) {
                exam.estimatedMinutes = mins;
                component.onChanged();
              }
            },
          ),
          selectField(
            labelText: 'Difficulty',
            value: exam.difficulty,
            options: [for (final d in difficultyOptions) (value: d, label: d)],
            onChanged: (val) {
              exam.difficulty = val;
              component.onChanged();
            },
          ),
          selectField(
            labelText: 'Review status',
            value: exam.reviewStatus,
            options: [
              for (final r in reviewStatusOptions) (value: r, label: r),
            ],
            onChanged: (val) {
              exam.reviewStatus = val;
              component.onChanged();
            },
          ),
        ]),
        checkboxField(
          labelText:
              'Focused examination (targeted OSCE/bedside station rather than comprehensive)',
          checked: exam.isFocused,
          onChanged: (checked) {
            exam.isFocused = checked;
            component.onChanged();
          },
        ),
      ]),
      div(classes: 'card form-stack', [
        StringListEditor(
          title: 'Required equipment',
          items: exam.equipment,
          placeholder: 'Add equipment item (e.g. Stethoscope)...',
          onChanged: component.onChanged,
        ),
      ]),
      div(classes: 'card form-stack', [
        StringListEditor(
          title: 'Learning objectives',
          items: exam.objectives,
          placeholder: 'Add a learning objective...',
          numbered: true,
          multiline: true,
          onChanged: component.onChanged,
        ),
      ]),
    ]);
  }

  Future<void> _deleteSection(ClinicalExamination exam, int idx) async {
    final sec = exam.sections[idx];
    final error = await SupabaseStaffService.instance.deleteMediaItems(
      MediaCollector.fromSection(sec),
    );
    if (error != null) {
      component.onStatus(error);
      return;
    }
    exam.sections.removeAt(idx);
    component.onStatus('Deleted section "${sec.title}" and its uploaded media.');
    component.onChanged();
  }

  Component _buildFrameworkTab(ClinicalExamination exam) {
    return div(classes: 'card form-stack', [
      h3([.text('Framework sections (${exam.sections.length})')]),
      p(classes: 'muted', [
        .text(
          'Expand any section to edit its title, positioning, subsections, or '
          'click "Edit step →" to edit full step content and media.',
        ),
      ]),
      div(classes: 'add-row', [
        input(
          classes: 'input',
          value: _newSectionTitle,
          attributes: {'placeholder': 'Add new top-level section...'},
          onInput: (val) => setState(() => _newSectionTitle = val.toString()),
        ),
        button(
          classes: 'btn btn-teal',
          onClick: _addSection,
          [.text('+ Add section')],
        ),
      ]),
      if (exam.sections.isEmpty)
        p(classes: 'muted', [.text('No sections yet. Add your first section above.')])
      else
        for (final (idx, sec) in exam.sections.indexed)
          SectionEditor(
            section: sec,
            index: idx,
            siblingCount: exam.sections.length,
            focusedSectionId: component.controller.selectedSectionId,
            onMoveUp: () {
              moveListItem(exam.sections, idx, idx - 1);
              component.onChanged();
            },
            onMoveDown: () {
              moveListItem(exam.sections, idx, idx + 1);
              component.onChanged();
            },
            onDelete: () => _deleteSection(exam, idx),
            onSelectStep: (step) => component.controller.selectStep(
              systemId: exam.systemId,
              examId: exam.id,
              stepId: step.id,
            ),
            onChanged: component.onChanged,
            onStatus: component.onStatus,
          ),
    ]);
  }

  Component _buildFindingsTab(ClinicalExamination exam) {
    return div(classes: 'card form-stack', [
      h3([.text('Key findings & interpretation (${exam.interpretation.length})')]),
      if (exam.interpretation.isEmpty)
        p(classes: 'muted', [.text('No key findings added yet.')])
      else
        for (final (idx, item) in exam.interpretation.indexed)
          div(classes: 'nested-card', [
            div(classes: 'editor-section-head', [
              span(
                classes: item.category == 'normal'
                    ? 'chip chip-green'
                    : 'chip chip-warn',
                [.text(item.category)],
              ),
              reorderActions(
                index: idx,
                count: exam.interpretation.length,
                deleteLabel: 'Delete',
                onMoveUp: () {
                  moveListItem(exam.interpretation, idx, idx - 1);
                  component.onChanged();
                },
                onMoveDown: () {
                  moveListItem(exam.interpretation, idx, idx + 1);
                  component.onChanged();
                },
                onDelete: () {
                  exam.interpretation.removeAt(idx);
                  component.onChanged();
                },
              ),
            ]),
            div(classes: 'form-grid-2', [
              textField(
                labelText: 'Finding',
                value: item.finding,
                onChanged: (val) {
                  item.finding = val;
                  component.onChanged();
                },
              ),
              selectField(
                labelText: 'Category',
                value: item.category,
                options: [
                  for (final c in findingCategoryOptions) (value: c, label: c),
                ],
                onChanged: (val) {
                  item.category = val;
                  component.onChanged();
                },
              ),
            ]),
            textAreaField(
              labelText: 'Clinical significance',
              value: item.significance,
              rows: 2,
              onChanged: (val) {
                item.significance = val;
                component.onChanged();
              },
            ),
            selectField(
              labelText: 'Linked clinical sign',
              value: item.linkedSignId ?? '',
              options: _signOptions,
              onChanged: (val) {
                item.linkedSignId = nullIfEmpty(val);
                component.onChanged();
              },
            ),
          ]),
      div(classes: 'add-row', [
        input(
          classes: 'input',
          value: _newFindingText,
          attributes: {'placeholder': 'Add key finding (e.g. Raised JVP > 4 cm)...'},
          onInput: (val) => setState(() => _newFindingText = val.toString()),
        ),
        button(
          classes: 'btn btn-teal btn-sm',
          onClick: _addFinding,
          [.text('+ Add finding')],
        ),
      ]),
    ]);
  }

  Component _buildCompletionTab(ClinicalExamination exam) {
    return div(classes: 'card form-stack', [
      StringListEditor(
        title: 'Completion checklist steps',
        items: exam.completionSteps,
        placeholder: 'Add closing step (e.g. Thank the patient and wash hands)...',
        numbered: true,
        multiline: true,
        emptyHint: 'No completion steps yet.',
        onChanged: component.onChanged,
      ),
    ]);
  }
}
