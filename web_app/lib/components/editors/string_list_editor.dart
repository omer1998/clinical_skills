import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../common/form_fields.dart';
import 'editor_helpers.dart';

/// Reusable ordered editor for any `List<String>` field.
class StringListEditor extends StatefulComponent {
  const StringListEditor({
    super.key,
    required this.title,
    required this.items,
    required this.placeholder,
    required this.onChanged,
    this.multiline = false,
    this.numbered = false,
    this.emptyHint = 'No items yet.',
  });

  final String title;
  final List<String> items;
  final String placeholder;
  final VoidCallback onChanged;
  final bool multiline;
  final bool numbered;
  final String emptyHint;

  @override
  State<StringListEditor> createState() => _StringListEditorState();
}

class _StringListEditorState extends State<StringListEditor> {
  String _draft = '';
  int _draftResetCounter = 0;
  int _listRevision = 0;

  void _addItem() {
    final value = _draft.trim();
    if (value.isEmpty) return;
    component.items.add(value);
    setState(() {
      _draft = '';
      _draftResetCounter++;
      _listRevision++;
    });
    component.onChanged();
  }

  @override
  Component build(BuildContext context) {
    final items = component.items;
    return div(classes: 'editor-section', [
      label(classes: 'field-label', [
        .text('${component.title} (${items.length})'),
      ]),
      if (items.isEmpty)
        p(classes: 'muted', [.text(component.emptyHint)])
      else
        div(classes: 'editor-list', [
          for (final (idx, item) in items.indexed)
            div(
              key: ValueKey('row_${_listRevision}_$idx'),
              classes: 'editor-list-row',
              [
                if (component.numbered)
                  span(classes: 'step-num', [.text('${idx + 1}')]),
                if (component.multiline)
                  textarea(
                    classes: 'textarea',
                    rows: 2,
                    onInput: (val) {
                      items[idx] = val.toString();
                      component.onChanged();
                    },
                    [.text(item)],
                  )
                else
                  input(
                    classes: 'input',
                    value: item,
                    onInput: (val) {
                      items[idx] = val.toString();
                      component.onChanged();
                    },
                  ),
                reorderActions(
                  index: idx,
                  count: items.length,
                  onMoveUp: () {
                    moveListItem(items, idx, idx - 1);
                    setState(() => _listRevision++);
                    component.onChanged();
                  },
                  onMoveDown: () {
                    moveListItem(items, idx, idx + 1);
                    setState(() => _listRevision++);
                    component.onChanged();
                  },
                  onDelete: () {
                    items.removeAt(idx);
                    setState(() => _listRevision++);
                    component.onChanged();
                  },
                ),
              ],
            ),
        ]),
      div(classes: 'add-row', [
        input(
          key: ValueKey('draft_$_draftResetCounter'),
          classes: 'input',
          value: _draft,
          attributes: {'placeholder': component.placeholder},
          onInput: (val) => setState(() => _draft = val.toString()),
        ),
        button(
          classes: 'btn btn-teal btn-sm',
          onClick: _addItem,
          [.text('+ Add')],
        ),
      ]),
    ]);
  }
}
