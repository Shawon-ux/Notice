import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'mock_api_config.dart';
import 'mock_notice_server.dart';

/// Hooks the adapter calls on every request. Kept as plain functions so the
/// adapter does not depend on Riverpod and is easy to test.
class MockApiHooks {
  const MockApiHooks({
    required this.isOnline,
    required this.takeLoadFailure,
    required this.takeSaveFailure,
    required this.serveEmpty,
  });

  /// False when the device has no network, which mimics a real request
  /// failing when the internet is switched off.
  final Future<bool> Function() isOnline;

  /// Debug switch: fail the next GET once.
  final bool Function() takeLoadFailure;

  /// Debug switch: fail the next POST once.
  final bool Function() takeSaveFailure;

  /// Debug switch: answer GET with an empty list.
  final bool Function() serveEmpty;
}

/// A Dio [HttpClientAdapter] that routes requests to [MockNoticeServer]
/// instead of the network.
class MockApiAdapter implements HttpClientAdapter {
  MockApiAdapter({
    required this.server,
    required this.hooks,
    this.loadDelay = MockApiConfig.loadDelay,
    this.saveDelay = MockApiConfig.saveDelay,
  });

  final MockNoticeServer server;
  final MockApiHooks hooks;
  final Duration loadDelay;
  final Duration saveDelay;

  static final RegExp _readPath = RegExp(r'^/notices/([^/]+)/(read|unread)$');

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isGet = options.method.toUpperCase() == 'GET';
    await Future<void>.delayed(isGet ? loadDelay : saveDelay);

    if (!await hooks.isOnline()) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'No internet connection',
      );
    }

    final failArmed = isGet ? hooks.takeLoadFailure() : hooks.takeSaveFailure();
    if (failArmed) {
      return _json(503, {'message': 'Simulated failure (debug switch)'});
    }

    final path = options.uri.path;
    final MockResponse response;
    if (isGet && path == '/notices') {
      response = await server.getNotices(
        filter: options.uri.queryParameters['filter'],
        empty: hooks.serveEmpty(),
      );
    } else if (!isGet && path == '/notices/read-all') {
      response = await server.readAll();
    } else if (!isGet && _readPath.hasMatch(path)) {
      final match = _readPath.firstMatch(path)!;
      response = await server.setRead(
        Uri.decodeComponent(match.group(1)!),
        isRead: match.group(2) == 'read',
      );
    } else {
      response = const MockResponse(404, {'message': 'Unknown route'});
    }
    return _json(response.statusCode, response.body);
  }

  ResponseBody _json(int status, Map<String, dynamic> body) {
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
