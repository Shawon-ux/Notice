import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_switches.freezed.dart';
part 'debug_switches.g.dart';

/// Switches that make the mock API misbehave on purpose so the error and
/// rollback paths can be shown. There are no random errors anywhere.
@freezed
abstract class DebugSwitchState with _$DebugSwitchState {
  const factory DebugSwitchState({
    /// The next GET /notices fails once, then this flag turns itself off.
    @Default(false) bool failNextLoad,

    /// The next POST (mark read, mark unread, read all) fails once.
    @Default(false) bool failNextSave,

    /// While on, GET /notices answers with an empty list.
    @Default(false) bool emptyResponse,
  }) = _DebugSwitchState;
}

@Riverpod(keepAlive: true)
class DebugSwitches extends _$DebugSwitches {
  @override
  DebugSwitchState build() => const DebugSwitchState();

  void setFailNextLoad(bool value) =>
      state = state.copyWith(failNextLoad: value);

  void setFailNextSave(bool value) =>
      state = state.copyWith(failNextSave: value);

  void setEmptyResponse(bool value) =>
      state = state.copyWith(emptyResponse: value);

  /// Returns true once if a load failure is armed, and disarms it.
  bool takeLoadFailure() {
    if (!state.failNextLoad) return false;
    state = state.copyWith(failNextLoad: false);
    return true;
  }

  /// Returns true once if a save failure is armed, and disarms it.
  bool takeSaveFailure() {
    if (!state.failNextSave) return false;
    state = state.copyWith(failNextSave: false);
    return true;
  }
}
