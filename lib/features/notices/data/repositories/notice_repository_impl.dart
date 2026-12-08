import 'package:dio/dio.dart';

import '../../domain/entities/notice.dart';
import '../../domain/failures/notice_failure.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/notice_remote_data_source.dart';
import '../datasources/read_state_local_store.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._remote, this._local);

  final NoticeRemoteDataSource _remote;
  final ReadStateLocalStore _local;

  /// Ids from the last successful fetch, used to save "mark all read".
  Set<String> _knownIds = {};

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) {
    return _guard(() async {
      final feed = await _remote.getNotices(unreadOnly: unreadOnly);
      final saved = _local.readAll();
      final notices = feed.notices.map((dto) {
        final notice = dto.toDomain();
        final savedFlag = saved[notice.id];
        return savedFlag == null ? notice : notice.copyWith(isRead: savedFlag);
      }).toList()..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));

      if (!unreadOnly) _knownIds = notices.map((n) => n.id).toSet();
      return unreadOnly ? notices.where((n) => !n.isRead).toList() : notices;
    });
  }

  @override
  Future<void> markRead(String id) => _guard(() async {
    await _remote.markRead(id);
    await _local.save({id: true});
  });

  @override
  Future<void> markUnread(String id) => _guard(() async {
    await _remote.markUnread(id);
    await _local.save({id: false});
  });

  @override
  Future<int> markAllRead() => _guard(() async {
    final updated = await _remote.markAllRead();
    await _local.save({for (final id in _knownIds) id: true});
    return updated;
  });

  /// Runs [action] and converts any error into a [NoticeFailure].
  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on NoticeFailure {
      rethrow;
    } on DioException catch (e) {
      throw switch (e.type) {
        DioExceptionType.connectionError ||
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout => const NoticeNetworkFailure(),
        DioExceptionType.badResponse => NoticeServerFailure(
          e.response?.statusCode,
        ),
        _ => NoticeUnknownFailure(e),
      };
    } catch (e) {
      throw NoticeUnknownFailure(e);
    }
  }
}
