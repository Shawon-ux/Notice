import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/debug/debug_switches.dart';
import '../../../core/storage/shared_preferences_provider.dart';
import '../domain/repositories/notice_repository.dart';
import 'datasources/notice_remote_data_source.dart';
import 'datasources/read_state_local_store.dart';
import 'mock/mock_api_adapter.dart';
import 'mock/mock_api_config.dart';
import 'mock/mock_notice_server.dart';
import 'repositories/notice_repository_impl.dart';

part 'notice_data_providers.g.dart';

@Riverpod(keepAlive: true)
MockNoticeServer mockNoticeServer(Ref ref) {
  return MockNoticeServer(
    loadSeed: () => rootBundle.loadString(MockApiConfig.seedAsset),
  );
}

/// Dio wired to the mock adapter. Swapping in a real backend means removing
/// the adapter and changing the base URL; nothing above this layer changes.
@Riverpod(keepAlive: true)
Dio noticeDio(Ref ref) {
  final switches = ref.read(debugSwitchesProvider.notifier);
  final connectivity = Connectivity();
  final dio = Dio(BaseOptions(baseUrl: MockApiConfig.baseUrl));
  dio.httpClientAdapter = MockApiAdapter(
    server: ref.watch(mockNoticeServerProvider),
    hooks: MockApiHooks(
      isOnline: () async {
        try {
          final results = await connectivity.checkConnectivity();
          return !results.every((r) => r == ConnectivityResult.none);
        } catch (_) {
          // If the platform cannot tell us, assume we are online.
          return true;
        }
      },
      takeLoadFailure: switches.takeLoadFailure,
      takeSaveFailure: switches.takeSaveFailure,
      serveEmpty: () => ref.read(debugSwitchesProvider).emptyResponse,
    ),
  );
  ref.onDispose(dio.close);
  return dio;
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepositoryImpl(Ref ref) {
  return NoticeRepositoryImpl(
    NoticeRemoteDataSource(ref.watch(noticeDioProvider)),
    ReadStateLocalStore(ref.watch(sharedPreferencesProvider)),
  );
}
