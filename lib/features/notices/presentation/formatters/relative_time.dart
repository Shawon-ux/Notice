import 'package:easy_localization/easy_localization.dart';

import '../../../../core/l10n/localized_digits.dart';

/// Short, scannable time labels: "Just now", "12 min ago", "2 h ago",
/// "Yesterday", a weekday within the last week, then a date.
String formatRelativeTime(
  DateTime time, {
  required DateTime now,
  required String languageCode,
}) {
  final diff = now.difference(time);
  if (diff.inMinutes < 1) return 'time.justNow'.tr();
  if (diff.inMinutes < 60) {
    return 'time.minutesAgo'.tr(
      args: [localizeDigits(diff.inMinutes, languageCode)],
    );
  }

  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(time.year, time.month, time.day);
  final daysAgo = today.difference(day).inDays;

  if (daysAgo <= 0) {
    return 'time.hoursAgo'.tr(
      args: [localizeDigits(diff.inHours, languageCode)],
    );
  }
  if (daysAgo == 1) return 'time.yesterday'.tr();
  if (daysAgo < 7) return DateFormat.E(languageCode).format(time);
  return DateFormat.MMMd(languageCode).format(time);
}
