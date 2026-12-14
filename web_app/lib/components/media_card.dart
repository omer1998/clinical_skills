import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../models/clinical_models.dart';

/// Renders an illustration, video, interactive guide, or placeholder cleanly in HTML.
class MediaCard extends StatefulComponent {
  const MediaCard({super.key, required this.media});

  final ClinicalMedia media;

  @override
  State<MediaCard> createState() => _MediaCardState();
}

class _MediaCardState extends State<MediaCard> {
  int _slide = 0;

  @override
  Component build(BuildContext context) {
    final m = component.media;

    if (m.type == 'interactiveGuide' && m.guideSteps.isNotEmpty) {
      final total = m.guideSteps.length;
      return div(classes: 'card', [
        div(
          styles: Styles(
            display: .flex,
            justifyContent: .spaceBetween,
            alignItems: .center,
          ),
          [
            h3([.text(m.title)]),
            span(classes: 'chip chip-teal', [.text('${_slide + 1} / $total')]),
          ],
        ),
        p(classes: 'muted', [.text(m.caption)]),
        div(classes: 'setup-strip', [
          p([.text(m.guideSteps[_slide])]),
        ]),
        div(
          styles: Styles(display: .flex, justifyContent: .spaceBetween),
          [
            button(
              classes: 'btn',
              disabled: _slide == 0,
              onClick: () => setState(() => _slide--),
              [.text('← Back')],
            ),
            button(
              classes: 'btn btn-teal',
              disabled: _slide >= total - 1,
              onClick: () => setState(() => _slide++),
              [.text('Next →')],
            ),
          ],
        ),
      ]);
    }

    final src = m.remoteUrl ?? (m.assetPath != null ? '/${m.assetPath}' : null);
    if (m.isPlaceholder || src == null) {
      return div([
        div(classes: 'media-placeholder', [
          h3([.text(m.title)]),
          p(classes: 'muted', [
            .text('Placeholder ${m.type} · original media pending'),
          ]),
        ]),
        p(classes: 'muted', [.text(m.caption)]),
      ]);
    }

    if (m.type == 'video') {
      return div([
        video(
          src: src,
          controls: true,
          classes: 'media-img',
          [],
        ),
        p(classes: 'muted', [.text(m.caption)]),
      ]);
    }

    return div([
      img(src: src, alt: m.title, classes: 'media-img'),
      p(classes: 'muted', [.text(m.caption)]),
    ]);
  }
}
