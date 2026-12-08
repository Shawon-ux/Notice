import 'dart:async';

import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/entities/notice_category.dart';
import 'package:notice_board/features/notices/domain/failures/notice_failure.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';

Notice testNotice(String id, {bool isRead = false, int hoursAgo = 1}) => Notice(
  id: id,
  category: NoticeCategory.exams,
  titleEn: 'Title $id',
  titleBn: 'শিরোনাম $id',
  bodyEn: 'Body of $id',
  bodyBn: 'বিবরণ $id',
  publishedAt: DateTime.now().subtract(Duration(hours: hoursAgo)),
  isRead: isRead,
);

/// In-memory repository whose failures and timing the test controls.
class FakeNoticeRepository implements NoticeRepository {
  FakeNoticeRepository(this.notices);

  List<Notice> notices;
  bool failLoad = false;
  bool failSave = false;

  /// When set, loads wait for this before answering.
  Completer<void>? loadGate;

  /// When set, saves wait for this before answering.
  Completer<void>? saveGate;

  int fetchCalls = 0;
  int saveCalls = 0;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    fetchCalls++;
    await loadGate?.future;
    if (failLoad) throw const NoticeNetworkFailure();
    return unreadOnly ? notices.where((n) => !n.isRead).toList() : notices;
  }

  Future<void> _save(void Function() apply) async {
    saveCalls++;
    await saveGate?.future;
    if (failSave) throw const NoticeServerFailure(503);
    apply();
  }

  void _set(String id, bool isRead) => notices = [
    for (final n in notices) n.id == id ? n.copyWith(isRead: isRead) : n,
  ];

  @override
  Future<void> markRead(String id) => _save(() => _set(id, true));

  @override
  Future<void> markUnread(String id) => _save(() => _set(id, false));

  @override
  Future<int> markAllRead() async {
    var count = 0;
    await _save(() {
      count = notices.where((n) => !n.isRead).length;
      notices = [for (final n in notices) n.copyWith(isRead: true)];
    });
    return count;
  }
}
