import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_category.dart';

part 'notice_view_state.g.dart';

/// The filter chips, in the order they appear.
enum NoticeFilter {
  all,
  unread,
  exams(NoticeCategory.exams),
  classes(NoticeCategory.classes),
  general(NoticeCategory.general);

  const NoticeFilter([this.category]);

  /// Set for the category chips, null for All and Unread.
  final NoticeCategory? category;
}

/// Which filter chip is selected.
@riverpod
class SelectedNoticeFilter extends _$SelectedNoticeFilter {
  @override
  NoticeFilter build() => NoticeFilter.all;

  void select(NoticeFilter filter) => state = filter;
}

/// The id of the notice that is open in place, if any. One at a time keeps
/// the list easy to scan.
@riverpod
class ExpandedNotice extends _$ExpandedNotice {
  @override
  String? build() => null;

  void toggle(String id) => state = state == id ? null : id;

  void collapse() => state = null;
}

/// Applies [filter] to [notices].
///
/// Under "Unread" the notice that is open stays visible even though opening
/// it marked it read; it would be jarring for it to vanish mid-read. It
/// leaves the list when closed.
List<Notice> applyNoticeFilter(
  List<Notice> notices,
  NoticeFilter filter, {
  String? expandedId,
}) {
  final category = filter.category;
  return switch (filter) {
    NoticeFilter.all => notices,
    NoticeFilter.unread =>
      notices.where((n) => !n.isRead || n.id == expandedId).toList(),
    _ => notices.where((n) => n.category == category).toList(),
  };
}
