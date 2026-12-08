import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice_board/features/notices/data/datasources/read_state_local_store.dart';
import 'package:notice_board/features/notices/data/mock/mock_api_adapter.dart';
import 'package:notice_board/features/notices/data/mock/mock_notice_server.dart';
import 'package:notice_board/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_board/features/notices/domain/failures/notice_failure.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Harness {
  _Harness(SharedPreferences prefs, {MockNoticeServer? server})
    : server = server ?? _server() {
    final dio = Dio(BaseOptions(baseUrl: 'https://mock.test'))
      ..httpClientAdapter = MockApiAdapter(
        server: this.server,
        loadDelay: Duration.zero,
        saveDelay: Duration.zero,
        hooks: MockApiHooks(
          isOnline: () async => online,
          takeLoadFailure: () {
            final fire = failLoad;
            failLoad = false;
            return fire;
          },
          takeSaveFailure: () {
            final fire = failSave;
            failSave = false;
            return fire;
          },
          serveEmpty: () => empty,
        ),
      );
    repository = NoticeRepositoryImpl(
      NoticeRemoteDataSource(dio),
      ReadStateLocalStore(prefs),
    );
  }

  static MockNoticeServer _server() => MockNoticeServer(
    loadSeed: () => File('assets/mock/notices.json').readAsString(),
  );

  final MockNoticeServer server;
  late final NoticeRepositoryImpl repository;
  bool online = true;
  bool failLoad = false;
  bool failSave = false;
  bool empty = false;
}

void main() {
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
  });

  test('loads all 12 notices, newest first', () async {
    final notices = await _Harness(prefs).repository.fetchNotices();
    expect(notices, hasLength(12));
    for (var i = 1; i < notices.length; i++) {
      expect(
        notices[i - 1].publishedAt.isAfter(notices[i].publishedAt) ||
            notices[i - 1].publishedAt == notices[i].publishedAt,
        isTrue,
      );
    }
  });

  test('unread filter returns only unread notices', () async {
    final notices = await _Harness(prefs).repository
        .fetchNotices(unreadOnly: true);
    expect(notices, isNotEmpty);
    expect(notices.every((n) => !n.isRead), isTrue);
  });

  test('mark read is returned by the next GET and saved locally', () async {
    final h = _Harness(prefs);
    await h.repository.markRead('n_001');
    final notices = await h.repository.fetchNotices();
    expect(notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
    expect(ReadStateLocalStore(prefs).readAll()['n_001'], isTrue);
  });

  test('read flags survive a restart (fresh server, same storage)', () async {
    await _Harness(prefs).repository.markRead('n_003');
    final afterRestart = await _Harness(prefs).repository.fetchNotices();
    expect(afterRestart.firstWhere((n) => n.id == 'n_003').isRead, isTrue);
  });

  test('mark all read leaves nothing unread', () async {
    final h = _Harness(prefs);
    await h.repository.fetchNotices();
    final updated = await h.repository.markAllRead();
    expect(updated, greaterThan(0));
    final unread = await h.repository.fetchNotices(unreadOnly: true);
    expect(unread, isEmpty);
  });

  test('debug switch fails the next save once, then works', () async {
    final h = _Harness(prefs)..failSave = true;
    await expectLater(
      h.repository.markRead('n_001'),
      throwsA(isA<NoticeServerFailure>()),
    );
    expect(ReadStateLocalStore(prefs).readAll()['n_001'], isNull);
    await h.repository.markRead('n_001');
    expect(ReadStateLocalStore(prefs).readAll()['n_001'], isTrue);
  });

  test('offline load becomes a network failure', () async {
    final h = _Harness(prefs)..online = false;
    await expectLater(
      h.repository.fetchNotices(),
      throwsA(isA<NoticeNetworkFailure>()),
    );
  });

  test('empty switch serves an empty list', () async {
    final h = _Harness(prefs)..empty = true;
    expect(await h.repository.fetchNotices(), isEmpty);
  });
}
