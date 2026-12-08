import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../entities/notice.dart';

part 'notice_repository.g.dart';

/// Contract the presentation layer talks to. Every method throws a
/// `NoticeFailure` when something goes wrong.
abstract interface class NoticeRepository {
  /// All notices, newest first, with locally saved read flags applied.
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});

  /// Marks one notice as read on the server and saves it locally.
  Future<void> markRead(String id);

  /// Marks one notice as unread again (used by swipe and undo).
  Future<void> markUnread(String id);

  /// Marks every notice as read. Returns how many were updated.
  Future<int> markAllRead();
}

/// Bound to the real implementation in `main.dart`. Keeping the binding out
/// of this file is what lets screens depend on the domain only.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError('noticeRepositoryProvider must be overridden');
}
