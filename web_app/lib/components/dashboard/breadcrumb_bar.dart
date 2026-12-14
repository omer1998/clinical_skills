import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../controllers/dashboard_controller.dart';
import '../../models/clinical_models.dart';

/// Sticky hierarchy breadcrumb & quick-return navigation bar.
/// Always visible while scrolling inside an examination or step editor.
class BreadcrumbBar extends StatelessComponent {
  const BreadcrumbBar({
    super.key,
    required this.controller,
    required this.bundle,
  });

  final DashboardController controller;
  final ClinicalBundle bundle;

  @override
  Component build(BuildContext context) {
    final system = bundle.systems.first;
    final exam = controller.activeExam;
    final stepLoc = controller.activeStepLocation;

    if (exam == null) return div([]);

    final backLabel = stepLoc != null
        ? '← Back to ${exam.title}'
        : '← Back to ${system.name}';

    return div(classes: 'breadcrumb-bar', [
      div(classes: 'breadcrumb-top', [
        button(
          classes: 'btn btn-sm breadcrumb-back',
          onClick: controller.navigateBack,
          [.text(backLabel)],
        ),
        if (stepLoc != null)
          div(classes: 'row-actions', [
            span(classes: 'chip chip-teal', [
              .text('Step ${stepLoc.flatIndex + 1} / ${stepLoc.totalSteps}'),
            ]),
            button(
              classes: 'btn btn-sm',
              disabled: stepLoc.flatIndex == 0,
              onClick: () => controller.selectAdjacentStep(-1),
              [.text('← Prev')],
            ),
            button(
              classes: 'btn btn-sm',
              disabled: stepLoc.flatIndex >= stepLoc.totalSteps - 1,
              onClick: () => controller.selectAdjacentStep(1),
              [.text('Next →')],
            ),
          ]),
      ]),
      nav(classes: 'breadcrumb-trail', [
        button(
          classes: 'crumb-link',
          onClick: () => controller.selectSystem(system.id),
          [.text(system.name)],
        ),
        span(classes: 'crumb-sep', [.text('›')]),
        if (stepLoc == null)
          span(classes: 'crumb-current', [.text(exam.title)])
        else ...[
          button(
            classes: 'crumb-link',
            onClick: () => controller.selectExam(exam.id, systemId: system.id),
            [.text(exam.title)],
          ),
          for (final sec in stepLoc.sectionPath) ...[
            span(classes: 'crumb-sep', [.text('›')]),
            button(
              classes: 'crumb-link',
              onClick: () => controller.selectSection(
                systemId: system.id,
                examId: exam.id,
                sectionId: sec.id,
              ),
              [.text(sec.title.isEmpty ? 'Section' : sec.title)],
            ),
          ],
          span(classes: 'crumb-sep', [.text('›')]),
          span(classes: 'crumb-current', [
            .text(stepLoc.step.title.isEmpty ? 'Untitled step' : stepLoc.step.title),
          ]),
        ],
      ]),
    ]);
  }
}
