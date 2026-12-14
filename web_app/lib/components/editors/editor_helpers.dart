/// Shared pure helpers and option constants for Staff CMS editors.
library;

const List<String> systemIconKeys = [
  'cardiovascular',
  'respiratory',
  'abdominal',
  'neurological',
  'musculoskeletal',
  'endocrine',
];

const List<String> difficultyOptions = [
  'foundation',
  'intermediate',
  'advanced',
];

const List<String> reviewStatusOptions = [
  'draft',
  'pendingClinicalReview',
  'approved',
];

const List<String> mediaTypeOptions = [
  'illustration',
  'video',
  'interactiveGuide',
];

const List<String> findingCategoryOptions = [
  'normal',
  'abnormal',
];

String slugify(String input) {
  return input
      .trim()
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
      .replaceAll(RegExp(r'^_|_$'), '');
}

String? nullIfEmpty(String value) {
  final trimmed = value.trim();
  return trimmed.isEmpty ? null : value;
}

void moveListItem<T>(List<T> items, int from, int to) {
  if (from < 0 || from >= items.length || to < 0 || to >= items.length) return;
  final item = items.removeAt(from);
  items.insert(to, item);
}

final RegExp _youtubeIdPattern = RegExp(r'^[a-zA-Z0-9_-]{11}$');

/// Extracts an 11-character YouTube video ID from watch, `youtu.be`, shorts,
/// live, or embed URLs. Returns `null` if not a recognized YouTube URL.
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

  return candidate != null && _youtubeIdPattern.hasMatch(candidate)
      ? candidate
      : null;
}

String youtubeEmbedUrl(String videoId) =>
    'https://www.youtube-nocookie.com/embed/$videoId?rel=0';
