// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns the list of notices and every change to read state.
///
/// Changes are optimistic: the list updates first, the server call runs
/// after, and only the notices that call touched are rolled back if it
/// fails.

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

/// Owns the list of notices and every change to read state.
///
/// Changes are optimistic: the list updates first, the server call runs
/// after, and only the notices that call touched are rolled back if it
/// fails.
final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, List<Notice>> {
  /// Owns the list of notices and every change to read state.
  ///
  /// Changes are optimistic: the list updates first, the server call runs
  /// after, and only the notices that call touched are rolled back if it
  /// fails.
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'920629e5f60a8e48566d2f2eb4acff90401b7c31';

/// Owns the list of notices and every change to read state.
///
/// Changes are optimistic: the list updates first, the server call runs
/// after, and only the notices that call touched are rolled back if it
/// fails.

abstract class _$NoticesController extends $AsyncNotifier<List<Notice>> {
  FutureOr<List<Notice>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Notice>>, List<Notice>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Notice>>, List<Notice>>,
              AsyncValue<List<Notice>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Number of unread notices, for the badge. Updates the moment a notice is
/// marked read because it is derived from the optimistic list.

@ProviderFor(unreadCount)
final unreadCountProvider = UnreadCountProvider._();

/// Number of unread notices, for the badge. Updates the moment a notice is
/// marked read because it is derived from the optimistic list.

final class UnreadCountProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// Number of unread notices, for the badge. Updates the moment a notice is
  /// marked read because it is derived from the optimistic list.
  UnreadCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unreadCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unreadCountHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return unreadCount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$unreadCountHash() => r'b61dcb4be4d21cbf6f9fcc88549941b6c46e9eaa';
