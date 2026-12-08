// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_view_state.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Which filter chip is selected.

@ProviderFor(SelectedNoticeFilter)
final selectedNoticeFilterProvider = SelectedNoticeFilterProvider._();

/// Which filter chip is selected.
final class SelectedNoticeFilterProvider
    extends $NotifierProvider<SelectedNoticeFilter, NoticeFilter> {
  /// Which filter chip is selected.
  SelectedNoticeFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedNoticeFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedNoticeFilterHash();

  @$internal
  @override
  SelectedNoticeFilter create() => SelectedNoticeFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeFilter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeFilter>(value),
    );
  }
}

String _$selectedNoticeFilterHash() =>
    r'7c9b5da3471aa57090562c8a9d77183a48af53d5';

/// Which filter chip is selected.

abstract class _$SelectedNoticeFilter extends $Notifier<NoticeFilter> {
  NoticeFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeFilter, NoticeFilter>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeFilter, NoticeFilter>,
              NoticeFilter,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The id of the notice that is open in place, if any. One at a time keeps
/// the list easy to scan.

@ProviderFor(ExpandedNotice)
final expandedNoticeProvider = ExpandedNoticeProvider._();

/// The id of the notice that is open in place, if any. One at a time keeps
/// the list easy to scan.
final class ExpandedNoticeProvider
    extends $NotifierProvider<ExpandedNotice, String?> {
  /// The id of the notice that is open in place, if any. One at a time keeps
  /// the list easy to scan.
  ExpandedNoticeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'expandedNoticeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$expandedNoticeHash();

  @$internal
  @override
  ExpandedNotice create() => ExpandedNotice();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$expandedNoticeHash() => r'5a1c714b1f21286be1ac0ced37efa38202d52bd3';

/// The id of the notice that is open in place, if any. One at a time keeps
/// the list easy to scan.

abstract class _$ExpandedNotice extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
