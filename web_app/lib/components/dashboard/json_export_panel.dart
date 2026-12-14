import 'dart:convert';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../models/clinical_models.dart';
import '../../services/browser_file_service.dart';

/// Displays formatted bundle JSON with Copy and Download actions.
class JsonExportPanel extends StatelessComponent {
  const JsonExportPanel({
    super.key,
    required this.bundle,
    required this.systemId,
    required this.onStatus,
  });

  final ClinicalBundle bundle;
  final String systemId;
  final void Function(String message) onStatus;

  @override
  Component build(BuildContext context) {
    final pretty =
        '${const JsonEncoder.withIndent('  ').convert(bundle.toJson())}\n';

    return div(classes: 'card form-stack', [
      div(classes: 'editor-section-head', [
        h3([.text('assets/content/$systemId.json (v${bundle.version})')]),
        div(classes: 'row-actions', [
          button(
            classes: 'btn btn-sm',
            onClick: () {
              BrowserFileService.copyText(pretty);
              onStatus('Copied JSON to clipboard.');
            },
            [.text('Copy JSON')],
          ),
          button(
            classes: 'btn btn-sm btn-teal',
            onClick: () {
              BrowserFileService.downloadJson(
                fileName: '$systemId.json',
                jsonText: pretty,
              );
              onStatus('Downloaded $systemId.json.');
            },
            [.text('Download .json')],
          ),
        ]),
      ]),
      textarea(classes: 'code-box', rows: 22, [.text(pretty)]),
    ]);
  }
}
