import 'package:easy_localization/easy_localization.dart';

/// Section a notice is listed under, so the list reads like a timeline.
enum NoticeDayGroup {
  today,
  yesterday,
  thisWeek,
  older;

  String get label => 'groups.$name'.tr();

  static NoticeDayGroup of(DateTime time, {required DateTime now}) {
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(time.year, time.month, time.day);
    final daysAgo = today.difference(day).inDays;
    if (daysAgo <= 0) return NoticeDayGroup.today;
    if (daysAgo == 1) return NoticeDayGroup.yesterday;
    if (daysAgo < 7) return NoticeDayGroup.thisWeek;
    return NoticeDayGroup.older;
  }
}
