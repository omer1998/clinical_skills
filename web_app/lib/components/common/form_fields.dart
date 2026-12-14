/// Concise, consistent form field builders shared across all Staff CMS editors.
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

Component textField({
  required String labelText,
  required String value,
  required void Function(String value) onChanged,
  String? placeholder,
  InputType type = InputType.text,
  bool disabled = false,
}) {
  return div([
    label(classes: 'field-label', [.text(labelText)]),
    input(
      classes: 'input',
      type: type,
      value: value,
      disabled: disabled,
      attributes: placeholder != null ? {'placeholder': placeholder} : null,
      onInput: (val) => onChanged(val.toString()),
    ),
  ]);
}

Component textAreaField({
  required String labelText,
  required String value,
  required void Function(String value) onChanged,
  int rows = 3,
}) {
  return div([
    label(classes: 'field-label', [.text(labelText)]),
    textarea(
      classes: 'textarea',
      rows: rows,
      onInput: (val) => onChanged(val.toString()),
      [.text(value)],
    ),
  ]);
}

Component selectField({
  required String labelText,
  required String value,
  required List<({String value, String label})> options,
  required void Function(String value) onChanged,
}) {
  return div([
    label(classes: 'field-label', [.text(labelText)]),
    select(
      classes: 'select',
      value: value,
      onChange: (values) {
        if (values.isNotEmpty) onChanged(values.first);
      },
      [
        for (final opt in options)
          option(
            value: opt.value,
            selected: value == opt.value,
            [.text(opt.label)],
          ),
      ],
    ),
  ]);
}

Component checkboxField({
  required String labelText,
  required bool checked,
  required void Function(bool checked) onChanged,
}) {
  return label(classes: 'checkbox-row', [
    input(
      type: InputType.checkbox,
      checked: checked,
      onChange: (val) => onChanged(val == true),
    ),
    span([.text(labelText)]),
  ]);
}

Component reorderActions({
  required int index,
  required int count,
  required VoidCallback onMoveUp,
  required VoidCallback onMoveDown,
  required VoidCallback onDelete,
  String deleteLabel = '✕',
  List<Component> extra = const [],
}) {
  return div(classes: 'row-actions', [
    button(
      classes: 'btn btn-sm',
      disabled: index == 0,
      onClick: onMoveUp,
      [.text('↑')],
    ),
    button(
      classes: 'btn btn-sm',
      disabled: index >= count - 1,
      onClick: onMoveDown,
      [.text('↓')],
    ),
    ...extra,
    button(
      classes: 'btn btn-sm btn-danger',
      onClick: onDelete,
      [.text(deleteLabel)],
    ),
  ]);
}
