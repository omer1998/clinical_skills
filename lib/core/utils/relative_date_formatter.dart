/// Formats a past [date] relative to [now] as a short, human-readable label.
String formatRelativeDate(DateTime date, DateTime now) {
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(date.year, date.month, date.day);
  final days = today.difference(day).inDays;

  if (days <= 0) return 'Today';
  if (days == 1) return 'Yesterday';
  if (days < 7) return '$days days ago';
  final weeks = days ~/ 7;
  if (weeks < 5) return weeks == 1 ? '1 week ago' : '$weeks weeks ago';
  final months = days ~/ 30;
  return months <= 1 ? '1 month ago' : '$months months ago';
}
