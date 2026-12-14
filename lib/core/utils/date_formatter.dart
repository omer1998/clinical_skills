/// Formats timestamps consistently for student-facing UI labels.
library;

const List<String> _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

/// Formats [dateTime] in local time as e.g. `Dec 11, 2026 · 8:04 PM`.
String formatDateTimeShort(DateTime dateTime) {
  final local = dateTime.toLocal();
  final month = _months[local.month - 1];
  final hour12 = local.hour % 12 == 0 ? 12 : local.hour % 12;
  final minute = local.minute.toString().padLeft(2, '0');
  final period = local.hour >= 12 ? 'PM' : 'AM';
  return '$month ${local.day}, ${local.year} · $hour12:$minute $period';
}
