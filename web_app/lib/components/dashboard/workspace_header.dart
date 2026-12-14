import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../controllers/dashboard_controller.dart';
import '../../models/clinical_models.dart';

/// Top header card for the active bundle: system title, version, unsaved
/// badge, delete system action, and publish button.
class WorkspaceHeader extends StatelessComponent {
  const WorkspaceHeader({
    super.key,
    required this.controller,
    required this.bundle,
  });

  final DashboardController controller;
  final ClinicalBundle bundle;

  String _formatUpdated(DateTime dt) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    final local = dt.toLocal();
    final hour12 = local.hour % 12 == 0 ? 12 : local.hour % 12;
    final minute = local.minute.toString().padLeft(2, '0');
    final period = local.hour >= 12 ? 'PM' : 'AM';
    return '${months[local.month - 1]} ${local.day}, ${local.year} · $hour12:$minute $period';
  }

  @override
  Component build(BuildContext context) {
    final isDirty = controller.isBundleDirty(bundle.id);
    final updatedAt = bundle.updatedAt;
    final publishLabel = controller.isPublishing
        ? 'Publishing...'
        : (controller.isConnectedToSupabase
            ? 'Publish to Supabase'
            : 'Save & Bump Version');

    return div(classes: 'card', [
      div(classes: 'editor-section-head', [
        div([
          div(classes: 'eyebrow', [.text(bundle.id)]),
          h1([.text('${bundle.systems.first.name} (v${bundle.version})')]),
          div(classes: 'chips', [
            if (updatedAt != null)
              span(classes: 'chip', [
                .text('Last updated: ${_formatUpdated(updatedAt)}'),
              ]),
            if (isDirty)
              span(classes: 'chip chip-warn', [.text('Unsaved changes')]),
          ]),
        ]),
        div(classes: 'row-actions', [
          button(
            classes: 'btn btn-sm btn-danger',
            onClick: () => controller.deleteSystem(bundle),
            [.text('Delete system')],
          ),
          button(
            classes: 'btn btn-primary',
            disabled: controller.isPublishing,
            onClick: () => controller.publishBundle(bundle),
            [.text(publishLabel)],
          ),
        ]),
      ]),
    ]);
  }
}
