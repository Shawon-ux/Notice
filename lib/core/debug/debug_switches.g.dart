// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_switches.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DebugSwitches)
final debugSwitchesProvider = DebugSwitchesProvider._();

final class DebugSwitchesProvider
    extends $NotifierProvider<DebugSwitches, DebugSwitchState> {
  DebugSwitchesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugSwitchesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugSwitchesHash();

  @$internal
  @override
  DebugSwitches create() => DebugSwitches();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugSwitchState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugSwitchState>(value),
    );
  }
}

String _$debugSwitchesHash() => r'cfaf394c21e6aa8d81e8a0d9a7f8001db09e07da';

abstract class _$DebugSwitches extends $Notifier<DebugSwitchState> {
  DebugSwitchState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DebugSwitchState, DebugSwitchState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DebugSwitchState, DebugSwitchState>,
              DebugSwitchState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
