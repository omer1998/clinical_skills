import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../models/clinical_models.dart';
import '../common/form_fields.dart';
import 'editor_helpers.dart';

/// Edits a `ClinicalSystem`'s metadata (name, summary, icon key, sort order).
class SystemEditor extends StatelessComponent {
  const SystemEditor({
    super.key,
    required this.bundle,
    required this.onChanged,
  });

  final ClinicalBundle bundle;
  final VoidCallback onChanged;

  @override
  Component build(BuildContext context) {
    final system = bundle.systems.first;
    final totalSteps = bundle.examinations.fold<int>(
      0,
      (sum, exam) => sum + exam.allSteps.length,
    );

    return div(classes: 'card form-stack', [
      div(classes: 'editor-section-head', [
        div([
          div(classes: 'eyebrow', [.text('System ID: ${system.id}')]),
          h3([.text('System details')]),
        ]),
        div(classes: 'chips', [
          span(classes: 'chip', [.text('${bundle.examinations.length} exams')]),
          span(classes: 'chip chip-teal', [.text('$totalSteps steps')]),
          span(classes: 'chip', [.text('${bundle.clinicalSigns.length} signs')]),
        ]),
      ]),
      div(classes: 'form-grid-2', [
        textField(
          labelText: 'System name',
          value: system.name,
          onChanged: (val) {
            system.name = val;
            onChanged();
          },
        ),
        selectField(
          labelText: 'Icon key',
          value: system.iconKey,
          options: [for (final k in systemIconKeys) (value: k, label: k)],
          onChanged: (val) {
            system.iconKey = val;
            onChanged();
          },
        ),
      ]),
      textAreaField(
        labelText: 'Summary',
        value: system.summary,
        onChanged: (val) {
          system.summary = val;
          onChanged();
        },
      ),
      div(classes: 'form-grid-2', [
        textField(
          labelText: 'Sort order',
          type: InputType.number,
          value: '${system.sortOrder}',
          onChanged: (val) {
            final parsed = int.tryParse(val);
            if (parsed != null) {
              system.sortOrder = parsed;
              onChanged();
            }
          },
        ),
        textField(
          labelText: 'Bundle version',
          value: 'v${bundle.version} (auto-increments on publish)',
          disabled: true,
          onChanged: (_) {},
        ),
      ]),
    ]);
  }
}
