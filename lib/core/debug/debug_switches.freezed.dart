// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'debug_switches.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DebugSwitchState {

/// The next GET /notices fails once, then this flag turns itself off.
 bool get failNextLoad;/// The next POST (mark read, mark unread, read all) fails once.
 bool get failNextSave;/// While on, GET /notices answers with an empty list.
 bool get emptyResponse;
/// Create a copy of DebugSwitchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DebugSwitchStateCopyWith<DebugSwitchState> get copyWith => _$DebugSwitchStateCopyWithImpl<DebugSwitchState>(this as DebugSwitchState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DebugSwitchState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DebugSwitchState&&(identical(other.failNextLoad, _this.failNextLoad) || other.failNextLoad == _this.failNextLoad)&&(identical(other.failNextSave, _this.failNextSave) || other.failNextSave == _this.failNextSave)&&(identical(other.emptyResponse, _this.emptyResponse) || other.emptyResponse == _this.emptyResponse));
}


@override
int get hashCode {
  final _this = this as DebugSwitchState;
  return Object.hash(runtimeType,_this.failNextLoad,_this.failNextSave,_this.emptyResponse);
}

@override
String toString() {
  final _this = this as DebugSwitchState;
  return 'DebugSwitchState(failNextLoad: ${_this.failNextLoad}, failNextSave: ${_this.failNextSave}, emptyResponse: ${_this.emptyResponse})';
}


}

/// @nodoc
abstract mixin class $DebugSwitchStateCopyWith<$Res>  {
  factory $DebugSwitchStateCopyWith(DebugSwitchState value, $Res Function(DebugSwitchState) _then) = _$DebugSwitchStateCopyWithImpl;
@useResult
$Res call({
 bool failNextLoad, bool failNextSave, bool emptyResponse
});




}
/// @nodoc
class _$DebugSwitchStateCopyWithImpl<$Res>
    implements $DebugSwitchStateCopyWith<$Res> {
  _$DebugSwitchStateCopyWithImpl(this._self, this._then);

  final DebugSwitchState _self;
  final $Res Function(DebugSwitchState) _then;

/// Create a copy of DebugSwitchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? failNextLoad = null,Object? failNextSave = null,Object? emptyResponse = null,}) {
  return _then(DebugSwitchState(
failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextSave: null == failNextSave ? _self.failNextSave : failNextSave // ignore: cast_nullable_to_non_nullable
as bool,emptyResponse: null == emptyResponse ? _self.emptyResponse : emptyResponse // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DebugSwitchState].
extension DebugSwitchStatePatterns on DebugSwitchState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DebugSwitchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DebugSwitchState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DebugSwitchState value)  $default,){
final _that = this;
switch (_that) {
case _DebugSwitchState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DebugSwitchState value)?  $default,){
final _that = this;
switch (_that) {
case _DebugSwitchState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool failNextLoad,  bool failNextSave,  bool emptyResponse)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DebugSwitchState() when $default != null:
return $default(_that.failNextLoad,_that.failNextSave,_that.emptyResponse);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool failNextLoad,  bool failNextSave,  bool emptyResponse)  $default,) {final _that = this;
switch (_that) {
case _DebugSwitchState():
return $default(_that.failNextLoad,_that.failNextSave,_that.emptyResponse);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool failNextLoad,  bool failNextSave,  bool emptyResponse)?  $default,) {final _that = this;
switch (_that) {
case _DebugSwitchState() when $default != null:
return $default(_that.failNextLoad,_that.failNextSave,_that.emptyResponse);case _:
  return null;

}
}

}

/// @nodoc


class _DebugSwitchState implements DebugSwitchState {
  const _DebugSwitchState({this.failNextLoad = false, this.failNextSave = false, this.emptyResponse = false});
  

/// The next GET /notices fails once, then this flag turns itself off.
@override@JsonKey() final  bool failNextLoad;
/// The next POST (mark read, mark unread, read all) fails once.
@override@JsonKey() final  bool failNextSave;
/// While on, GET /notices answers with an empty list.
@override@JsonKey() final  bool emptyResponse;

/// Create a copy of DebugSwitchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DebugSwitchStateCopyWith<_DebugSwitchState> get copyWith => __$DebugSwitchStateCopyWithImpl<_DebugSwitchState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DebugSwitchState&&(identical(other.failNextLoad, failNextLoad) || other.failNextLoad == failNextLoad)&&(identical(other.failNextSave, failNextSave) || other.failNextSave == failNextSave)&&(identical(other.emptyResponse, emptyResponse) || other.emptyResponse == emptyResponse));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failNextLoad,failNextSave,emptyResponse);
}

@override
String toString() {
    return 'DebugSwitchState(failNextLoad: $failNextLoad, failNextSave: $failNextSave, emptyResponse: $emptyResponse)';
}


}

/// @nodoc
abstract mixin class _$DebugSwitchStateCopyWith<$Res> implements $DebugSwitchStateCopyWith<$Res> {
  factory _$DebugSwitchStateCopyWith(_DebugSwitchState value, $Res Function(_DebugSwitchState) _then) = __$DebugSwitchStateCopyWithImpl;
@override @useResult
$Res call({
 bool failNextLoad, bool failNextSave, bool emptyResponse
});




}
/// @nodoc
class __$DebugSwitchStateCopyWithImpl<$Res>
    implements _$DebugSwitchStateCopyWith<$Res> {
  __$DebugSwitchStateCopyWithImpl(this._self, this._then);

  final _DebugSwitchState _self;
  final $Res Function(_DebugSwitchState) _then;

/// Create a copy of DebugSwitchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failNextLoad = null,Object? failNextSave = null,Object? emptyResponse = null,}) {
  return _then(_DebugSwitchState(
failNextLoad: null == failNextLoad ? _self.failNextLoad : failNextLoad // ignore: cast_nullable_to_non_nullable
as bool,failNextSave: null == failNextSave ? _self.failNextSave : failNextSave // ignore: cast_nullable_to_non_nullable
as bool,emptyResponse: null == emptyResponse ? _self.emptyResponse : emptyResponse // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
