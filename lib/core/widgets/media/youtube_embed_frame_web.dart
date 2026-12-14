import 'dart:ui_web' as ui_web;

import 'package:clinical_examination/core/utils/youtube_utils.dart';
import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

final Set<String> _registeredViewTypes = {};

/// Registers and renders a privacy-enhanced, COEP-friendly YouTube `<iframe>`
/// on Flutter Web.
Widget buildYouTubeEmbedFrame(String videoId) {
  final viewType = 'youtube-embed-$videoId';
  if (_registeredViewTypes.add(viewType)) {
    ui_web.platformViewRegistry.registerViewFactory(viewType, (int viewId) {
      final iframe = web.HTMLIFrameElement()
        ..src = youtubeEmbedUrl(videoId)
        ..style.width = '100%'
        ..style.height = '100%'
        ..style.border = 'none'
        ..allow =
            'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; fullscreen'
        ..allowFullscreen = true;
      iframe.setAttribute('credentialless', '');
      iframe.setAttribute('referrerpolicy', 'strict-origin-when-cross-origin');
      return iframe;
    });
  }

  return HtmlElementView(viewType: viewType);
}

void openExternalUrl(String url) {
  web.window.open(url, '_blank');
}
