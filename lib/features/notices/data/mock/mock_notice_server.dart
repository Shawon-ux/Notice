import 'dart:convert';

/// A tiny in-memory backend that answers the four calls from the brief.
///
/// It is seeded from `assets/mock/notices.json` and keeps read flags in
/// memory, so after a successful POST the next GET returns the new state.
/// Timestamps are shifted so the newest notice is always recent, which keeps
/// "2 h ago" style labels meaningful whenever the app is opened.
class MockNoticeServer {
  MockNoticeServer({required this.loadSeed, DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  /// Returns the raw seed JSON. Injected so tests do not need asset bundles.
  final Future<String> Function() loadSeed;
  final DateTime Function() _clock;

  List<Map<String, dynamic>>? _notices;

  Future<List<Map<String, dynamic>>> _ensureSeeded() async {
    final existing = _notices;
    if (existing != null) return existing;

    final seed = jsonDecode(await loadSeed()) as Map<String, dynamic>;
    final anchor = DateTime.parse(seed['server_time'] as String);
    final shift = _clock().toUtc().difference(anchor);
    final notices = (seed['notices'] as List).cast<Map<String, dynamic>>().map((
      raw,
    ) {
      final copy = Map<String, dynamic>.of(raw);
      final published = DateTime.parse(raw['published_at'] as String);
      copy['published_at'] = published.add(shift).toIso8601String();
      return copy;
    }).toList();
    return _notices = notices;
  }

  /// GET /notices and GET /notices?filter=unread
  Future<MockResponse> getNotices({String? filter, bool empty = false}) async {
    final all = await _ensureSeeded();
    var notices = filter == 'unread'
        ? all.where((n) => n['is_read'] != true).toList()
        : List.of(all);

    // To see the empty state by hand, comment out the line below so the
    // server answers with no notices at all (or use the debug switch).
    if (empty) notices = const [];

    return MockResponse(200, {
      'server_time': _clock().toUtc().toIso8601String(),
      'notices': notices,
    });
  }

  /// POST /notices/{id}/read and the unread counterpart.
  Future<MockResponse> setRead(String id, {required bool isRead}) async {
    final all = await _ensureSeeded();
    final index = all.indexWhere((n) => n['id'] == id);
    if (index == -1) {
      return const MockResponse(404, {'message': 'Notice not found'});
    }
    all[index] = {...all[index], 'is_read': isRead};
    return MockResponse(200, {'id': id, 'is_read': isRead});
  }

  /// POST /notices/read-all
  Future<MockResponse> readAll() async {
    final all = await _ensureSeeded();
    var updated = 0;
    for (var i = 0; i < all.length; i++) {
      if (all[i]['is_read'] != true) {
        all[i] = {...all[i], 'is_read': true};
        updated++;
      }
    }
    return MockResponse(200, {'updated': updated});
  }
}

class MockResponse {
  const MockResponse(this.statusCode, this.body);
  final int statusCode;
  final Map<String, dynamic> body;
}
