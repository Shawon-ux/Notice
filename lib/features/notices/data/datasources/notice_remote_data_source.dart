import 'package:dio/dio.dart';

import '../dto/notice_dto.dart';

/// Thin wrapper over the HTTP calls. Knows URLs and JSON, nothing else.
class NoticeRemoteDataSource {
  const NoticeRemoteDataSource(this._dio);

  final Dio _dio;

  Future<NoticeFeedDto> getNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );
    return NoticeFeedDto.fromJson(response.data!);
  }

  Future<void> markRead(String id) => _dio.post<Map<String, dynamic>>(
    '/notices/${Uri.encodeComponent(id)}/read',
  );

  Future<void> markUnread(String id) => _dio.post<Map<String, dynamic>>(
    '/notices/${Uri.encodeComponent(id)}/unread',
  );

  Future<int> markAllRead() async {
    final response = await _dio.post<Map<String, dynamic>>('/notices/read-all');
    return (response.data?['updated'] as num?)?.toInt() ?? 0;
  }
}
