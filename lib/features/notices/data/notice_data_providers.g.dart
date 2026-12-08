// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_data_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(mockNoticeServer)
final mockNoticeServerProvider = MockNoticeServerProvider._();

final class MockNoticeServerProvider
    extends
        $FunctionalProvider<
          MockNoticeServer,
          MockNoticeServer,
          MockNoticeServer
        >
    with $Provider<MockNoticeServer> {
  MockNoticeServerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockNoticeServerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockNoticeServerHash();

  @$internal
  @override
  $ProviderElement<MockNoticeServer> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MockNoticeServer create(Ref ref) {
    return mockNoticeServer(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockNoticeServer value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockNoticeServer>(value),
    );
  }
}

String _$mockNoticeServerHash() => r'3ed1a62d98b92bf4173c45b12221c81547d3c16e';

/// Dio wired to the mock adapter. Swapping in a real backend means removing
/// the adapter and changing the base URL; nothing above this layer changes.

@ProviderFor(noticeDio)
final noticeDioProvider = NoticeDioProvider._();

/// Dio wired to the mock adapter. Swapping in a real backend means removing
/// the adapter and changing the base URL; nothing above this layer changes.

final class NoticeDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Dio wired to the mock adapter. Swapping in a real backend means removing
  /// the adapter and changing the base URL; nothing above this layer changes.
  NoticeDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeDioProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return noticeDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$noticeDioHash() => r'e01213c5577a320c182b99ded4e8ad65e5203c17';

@ProviderFor(noticeRepositoryImpl)
final noticeRepositoryImplProvider = NoticeRepositoryImplProvider._();

final class NoticeRepositoryImplProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  NoticeRepositoryImplProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryImplProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryImplHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepositoryImpl(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryImplHash() =>
    r'3c2dfa4e56fc8c099a555030e59875eef81b2617';
