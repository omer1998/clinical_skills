import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../models/clinical_models.dart';
import '../../models/media_collector.dart';
import '../../services/supabase_staff_service.dart';
import '../common/form_fields.dart';
import 'editor_helpers.dart';
import 'media_list_editor.dart';
import 'string_list_editor.dart';

/// Full CRUD manager for `ClinicalSign` items in a bundle.
class SignEditor extends StatefulComponent {
  const SignEditor({
    super.key,
    required this.bundle,
    required this.systemId,
    required this.onChanged,
    required this.onStatus,
  });

  final ClinicalBundle bundle;
  final String systemId;
  final VoidCallback onChanged;
  final void Function(String message) onStatus;

  @override
  State<SignEditor> createState() => _SignEditorState();
}

class _SignEditorState extends State<SignEditor> {
  String? _selectedSignId;
  String _newSignName = '';
  String _newSignDef = '';

  void _addSign() {
    final name = _newSignName.trim();
    if (name.isEmpty) return;
    final slug = slugify(name);
    final suffix =
        slug.isEmpty ? '${DateTime.now().millisecondsSinceEpoch}' : slug;
    final sign = ClinicalSign(
      id: 'sign.$suffix',
      systemId: component.systemId,
      name: name,
      definition: _newSignDef.trim(),
      howToIdentify: '',
      examinationTechnique: '',
      clinicalSignificance: '',
      commonAssociations: [],
      linkedExaminationIds: component.bundle.examinations.isNotEmpty
          ? [component.bundle.examinations.first.id]
          : [],
      media: [],
      reviewStatus: 'pendingClinicalReview',
      sortOrder: component.bundle.clinicalSigns.length,
    );
    component.bundle.clinicalSigns.add(sign);
    setState(() {
      _newSignName = '';
      _newSignDef = '';
      _selectedSignId = sign.id;
    });
    component.onChanged();
  }

  void _syncSortOrders() {
    for (final (idx, sign) in component.bundle.clinicalSigns.indexed) {
      sign.sortOrder = idx;
    }
  }

  Future<void> _deleteSign(ClinicalSign sign) async {
    final error = await SupabaseStaffService.instance.deleteMediaItems(
      MediaCollector.fromSign(sign),
    );
    if (!mounted) return;
    if (error != null) {
      component.onStatus(error);
      return;
    }
    component.bundle.clinicalSigns.remove(sign);
    _syncSortOrders();
    if (_selectedSignId == sign.id) {
      setState(() => _selectedSignId = null);
    }
    component.onStatus(
      'Deleted clinical sign "${sign.name}" and its uploaded media.',
    );
    component.onChanged();
  }

  @override
  Component build(BuildContext context) {
    final selectedSign = _selectedSignId == null
        ? null
        : component.bundle.clinicalSigns
            .where((item) => item.id == _selectedSignId)
            .firstOrNull;

    if (selectedSign != null) {
      return _buildSignDetail(selectedSign);
    }

    return div([
      div(classes: 'card form-stack', [
        h3([.text('Add clinical sign')]),
        div(classes: 'form-grid-2', [
          input(
            classes: 'input',
            value: _newSignName,
            attributes: {'placeholder': 'Sign name (e.g. Osler nodes)'},
            onInput: (val) => setState(() => _newSignName = val.toString()),
          ),
          input(
            classes: 'input',
            value: _newSignDef,
            attributes: {'placeholder': 'Concise clinical definition'},
            onInput: (val) => setState(() => _newSignDef = val.toString()),
          ),
        ]),
        div([
          button(
            classes: 'btn btn-teal',
            onClick: _addSign,
            [.text('+ Add clinical sign')],
          ),
        ]),
      ]),
      if (component.bundle.clinicalSigns.isEmpty)
        div(classes: 'card', [
          p(classes: 'muted', [.text('No clinical signs in this system yet.')]),
        ])
      else
        for (final (idx, sign) in component.bundle.clinicalSigns.indexed)
          _buildSignCard(idx, sign),
    ]);
  }

  Component _buildSignCard(int idx, ClinicalSign sign) {
    final signs = component.bundle.clinicalSigns;
    return div(classes: 'card', [
      div(classes: 'editor-section-head', [
        div([
          h3([.text(sign.name)]),
          if (sign.definition.isNotEmpty)
            p(classes: 'muted', [.text(sign.definition)]),
          div(classes: 'chips', [
            span(classes: 'chip', [.text(sign.id)]),
            span(
              classes: sign.reviewStatus == 'approved'
                  ? 'chip chip-green'
                  : 'chip chip-warn',
              [.text(sign.reviewStatus)],
            ),
            span(classes: 'chip chip-teal', [.text('${sign.media.length} media')]),
          ]),
        ]),
        reorderActions(
          index: idx,
          count: signs.length,
          onMoveUp: () {
            moveListItem(signs, idx, idx - 1);
            _syncSortOrders();
            component.onChanged();
          },
          onMoveDown: () {
            moveListItem(signs, idx, idx + 1);
            _syncSortOrders();
            component.onChanged();
          },
          onDelete: () => _deleteSign(sign),
          extra: [
            button(
              classes: 'btn btn-sm btn-teal',
              onClick: () => setState(() => _selectedSignId = sign.id),
              [.text('Edit sign →')],
            ),
          ],
        ),
      ]),
    ]);
  }

  Component _buildSignDetail(ClinicalSign sign) {
    return div([
      div(classes: 'editor-section-head', [
        button(
          classes: 'btn',
          onClick: () => setState(() => _selectedSignId = null),
          [.text('← All clinical signs')],
        ),
        div(classes: 'row-actions', [
          span(classes: 'chip', [.text(sign.id)]),
          button(
            classes: 'btn btn-sm btn-danger',
            onClick: () => _deleteSign(sign),
            [.text('Delete sign')],
          ),
        ]),
      ]),
      div(classes: 'card form-stack', [
        div(classes: 'form-grid-2', [
          textField(
            labelText: 'Sign name',
            value: sign.name,
            onChanged: (val) {
              sign.name = val;
              component.onChanged();
            },
          ),
          selectField(
            labelText: 'Review status',
            value: sign.reviewStatus,
            options: [
              for (final r in reviewStatusOptions) (value: r, label: r),
            ],
            onChanged: (val) {
              sign.reviewStatus = val;
              component.onChanged();
            },
          ),
        ]),
        textAreaField(
          labelText: 'Definition',
          value: sign.definition,
          rows: 2,
          onChanged: (val) {
            sign.definition = val;
            component.onChanged();
          },
        ),
        textAreaField(
          labelText: 'How to identify',
          value: sign.howToIdentify,
          onChanged: (val) {
            sign.howToIdentify = val;
            component.onChanged();
          },
        ),
        textAreaField(
          labelText: 'Examination technique',
          value: sign.examinationTechnique,
          onChanged: (val) {
            sign.examinationTechnique = val;
            component.onChanged();
          },
        ),
        textAreaField(
          labelText: 'Normal vs abnormal comparison (optional)',
          value: sign.normalVsAbnormal ?? '',
          rows: 2,
          onChanged: (val) {
            sign.normalVsAbnormal = nullIfEmpty(val);
            component.onChanged();
          },
        ),
        textAreaField(
          labelText: 'Clinical significance',
          value: sign.clinicalSignificance,
          onChanged: (val) {
            sign.clinicalSignificance = val;
            component.onChanged();
          },
        ),
      ]),
      div(classes: 'card form-stack', [
        StringListEditor(
          title: 'Common clinical associations',
          items: sign.commonAssociations,
          placeholder: 'Add associated condition (e.g. Infective endocarditis)...',
          onChanged: component.onChanged,
        ),
      ]),
      div(classes: 'card form-stack', [
        label(classes: 'field-label', [.text('Linked examinations')]),
        if (component.bundle.examinations.isEmpty)
          p(classes: 'muted', [.text('No examinations in this system yet.')])
        else
          div(classes: 'checkbox-grid', [
            for (final exam in component.bundle.examinations)
              checkboxField(
                labelText: exam.title,
                checked: sign.linkedExaminationIds.contains(exam.id),
                onChanged: (checked) {
                  if (checked) {
                    if (!sign.linkedExaminationIds.contains(exam.id)) {
                      sign.linkedExaminationIds.add(exam.id);
                    }
                  } else {
                    sign.linkedExaminationIds.remove(exam.id);
                  }
                  component.onChanged();
                },
              ),
          ]),
      ]),
      div(classes: 'card form-stack', [
        MediaListEditor(
          ownerId: sign.id,
          folder: component.systemId,
          items: sign.media,
          onChanged: component.onChanged,
          onStatus: component.onStatus,
        ),
      ]),
    ]);
  }
}
