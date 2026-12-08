import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/failures/notice_failure.dart';
import '../../domain/repositories/notice_repository.dart';
import 'save_outcome.dart';

part 'notices_controller.g.dart';

/// Owns the list of notices and every change to read state.
///
/// Changes are optimistic: the list updates first, the server call runs
/// after, and only the notices that call touched are rolled back if it
/// fails.
@riverpod
class NoticesController extends _$NoticesController {
  /// Read state we are currently saving, by notice id. Guards against
  /// double taps and is re-applied if a refresh lands mid-save.
  final Map<String, bool> _pending = {};
  bool _markingAll = false;

  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  @override
  Future<List<Notice>> build() {
    return ref.watch(noticeRepositoryProvider).fetchNotices();
  }

  /// Pull to refresh. Keeps the current list on screen while loading. If the
  /// refresh fails and there is a list already, the list stays and the
  /// [NoticeFailure] is rethrown so the screen can say so.
  Future<void> refresh() async {
    final hadData = state.hasValue;
    try {
      final fresh = await _repository.fetchNotices();
      if (!ref.mounted) return;
      state = AsyncData(_withPending(fresh));
    } on NoticeFailure catch (failure, stack) {
      if (!ref.mounted) return;
      if (!hadData) {
        state = AsyncError(failure, stack);
        return;
      }
      rethrow;
    }
  }

  /// Marks a notice read straight away, then saves it.
  Future<SaveOutcome> markRead(String id) => _save(id, isRead: true);

  /// Marks a notice unread straight away, then saves it.
  Future<SaveOutcome> markUnread(String id) => _save(id, isRead: false);

  /// Marks every unread notice read straight away, then saves it.
  Future<SaveOutcome> markAllRead() async {
    final notices = state.value;
    if (notices == null || _markingAll) return SaveOutcome.skipped;

    final ids = {
      for (final n in notices)
        if (!n.isRead && !_pending.containsKey(n.id)) n.id,
    };
    if (ids.isEmpty) return SaveOutcome.skipped;

    _markingAll = true;
    for (final id in ids) {
      _pending[id] = true;
    }
    _patch(ids, isRead: true);
    try {
      await _repository.markAllRead();
      return SaveOutcome.saved;
    } on NoticeFailure {
      _patch(ids, isRead: false);
      return SaveOutcome.failed;
    } finally {
      _markingAll = false;
      ids.forEach(_pending.remove);
    }
  }

  Future<SaveOutcome> _save(String id, {required bool isRead}) async {
    final notices = state.value;
    if (notices == null || _pending.containsKey(id)) return SaveOutcome.skipped;
    final index = notices.indexWhere((n) => n.id == id);
    if (index == -1 || notices[index].isRead == isRead) {
      return SaveOutcome.skipped;
    }

    _pending[id] = isRead;
    _patch({id}, isRead: isRead);
    try {
      if (isRead) {
        await _repository.markRead(id);
      } else {
        await _repository.markUnread(id);
      }
      return SaveOutcome.saved;
    } on NoticeFailure {
      _patch({id}, isRead: !isRead);
      return SaveOutcome.failed;
    } finally {
      _pending.remove(id);
    }
  }

  /// Sets [isRead] on the given notices, leaving the rest untouched.
  void _patch(Set<String> ids, {required bool isRead}) {
    if (!ref.mounted) return;
    final notices = state.value;
    if (notices == null) return;
    state = AsyncData([
      for (final n in notices)
        ids.contains(n.id) ? n.copyWith(isRead: isRead) : n,
    ]);
  }

  /// A refresh that finishes while a save is running must not undo the
  /// optimistic change the student already sees.
  List<Notice> _withPending(List<Notice> notices) {
    if (_pending.isEmpty) return notices;
    return [
      for (final n in notices)
        _pending.containsKey(n.id) ? n.copyWith(isRead: _pending[n.id]!) : n,
    ];
  }
}

/// Number of unread notices, for the badge. Updates the moment a notice is
/// marked read because it is derived from the optimistic list.
@riverpod
int unreadCount(Ref ref) {
  final notices = ref.watch(noticesControllerProvider).value;
  return notices?.where((n) => !n.isRead).length ?? 0;
}
