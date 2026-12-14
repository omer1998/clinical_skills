/// Pure helper utilities for detecting and embedding YouTube video links.
library;

final RegExp _videoIdPattern = RegExp(r'^[a-zA-Z0-9_-]{11}$');

/// Extracts the 11-character YouTube video ID from standard watch, short
/// (`youtu.be`), shorts, or embed URLs. Returns `null` if [url] is not a
/// recognized YouTube link.
String? extractYouTubeVideoId(String? url) {
  if (url == null || url.trim().isEmpty) return null;
  final uri = Uri.tryParse(url.trim());
  if (uri == null || uri.host.isEmpty) return null;

  final host = uri.host.toLowerCase().replaceFirst(RegExp(r'^www\.'), '');
  String? candidate;

  if (host == 'youtu.be') {
    candidate = uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
  } else if (host == 'youtube.com' ||
      host == 'm.youtube.com' ||
      host == 'youtube-nocookie.com') {
    if (uri.pathSegments.isEmpty) return null;
    final first = uri.pathSegments.first;
    if (first == 'watch') {
      candidate = uri.queryParameters['v'];
    } else if ((first == 'embed' || first == 'shorts' || first == 'live') &&
        uri.pathSegments.length >= 2) {
      candidate = uri.pathSegments[1];
    }
  }

  if (candidate != null && _videoIdPattern.hasMatch(candidate)) {
    return candidate;
  }
  return null;
}

String youtubeEmbedUrl(String videoId, {bool autoplay = true}) =>
    'https://www.youtube-nocookie.com/embed/$videoId?rel=0${autoplay ? '&autoplay=1' : ''}';

String youtubeThumbnailUrl(String videoId) =>
    'https://img.youtube.com/vi/$videoId/hqdefault.jpg';

String youtubeWatchUrl(String videoId) =>
    'https://www.youtube.com/watch?v=$videoId';
