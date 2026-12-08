import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_board/features/notices/presentation/controllers/notice_view_state.dart';
import 'package:notice_board/features/notices/presentation/controllers/notices_controller.dart';
import 'package:notice_board/features/notices/presentation/controllers/save_outcome.dart';

import '../../../helpers/fake_notice_repository.dart';

void main() {
  late FakeNoticeRepository repo;
  late ProviderContainer container;

  setUp(() async {
    repo = FakeNoticeRepository([
      testNotice('a'),
      testNotice('b'),
      testNotice('c', isRead: true),
    ]);
    container = ProviderContainer(
      retry: (_, _) => null,
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
    );
    // Keep the auto-dispose providers alive for the whole test.
    container.listen(noticesControllerProvider, (_, _) {});
    container.listen(unreadCountProvider, (_, _) {});
    await container.read(noticesControllerProvider.future);
  });

  tearDown(() => container.dispose());

  NoticesController controller() =>
      container.read(noticesControllerProvider.notifier);
  bool isRead(String id) => container
      .read(noticesControllerProvider)
      .value!
      .firstWhere((n) => n.id == id)
      .isRead;

  test('unread count comes from the list', () {
    expect(container.read(unreadCountProvider), 2);
  });

  test('mark read updates at once, before the server answers', () async {
    repo.saveGate = Completer<void>();
    final pending = controller().markRead('a');
    expect(isRead('a'), isTrue);
    expect(container.read(unreadCountProvider), 1);
    repo.saveGate!.complete();
    expect(await pending, SaveOutcome.saved);
  });

  test('a failed save rolls the notice back to unread', () async {
    repo.failSave = true;
    expect(await controller().markRead('a'), SaveOutcome.failed);
    expect(isRead('a'), isFalse);
    expect(container.read(unreadCountProvider), 2);
  });

  test('double taps send only one save', () async {
    repo.saveGate = Completer<void>();
    final first = controller().markRead('a');
    final second = controller().markRead('a');
    repo.saveGate!.complete();
    expect(await first, SaveOutcome.saved);
    expect(await second, SaveOutcome.skipped);
    expect(repo.saveCalls, 1);
  });

  test('marking an already-read notice does nothing', () async {
    expect(await controller().markRead('c'), SaveOutcome.skipped);
    expect(repo.saveCalls, 0);
  });

  test('mark all read, and roll back only what it changed', () async {
    repo.failSave = true;
    expect(await controller().markAllRead(), SaveOutcome.failed);
    expect(isRead('a'), isFalse);
    expect(isRead('b'), isFalse);
    expect(isRead('c'), isTrue, reason: 'was read before, stays read');

    repo.failSave = false;
    expect(await controller().markAllRead(), SaveOutcome.saved);
    expect(container.read(unreadCountProvider), 0);
  });

  test('a refresh during a save keeps the optimistic change', () async {
    repo.saveGate = Completer<void>();
    final pending = controller().markRead('a');
    await controller().refresh();
    expect(isRead('a'), isTrue);
    repo.saveGate!.complete();
    await pending;
  });

  test('a failed refresh keeps the list and reports the failure', () async {
    repo.failLoad = true;
    await expectLater(controller().refresh(), throwsA(anything));
    expect(container.read(noticesControllerProvider).value, hasLength(3));
  });

  test('Unread filter keeps the open notice visible', () {
    final notices = [testNotice('a', isRead: true), testNotice('b')];
    expect(applyNoticeFilter(notices, NoticeFilter.unread).map((n) => n.id), [
      'b',
    ]);
    expect(
      applyNoticeFilter(
        notices,
        NoticeFilter.unread,
        expandedId: 'a',
      ).map((n) => n.id),
      ['a', 'b'],
    );
  });
}
