// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'labs_providers.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LabsState {

 List<LabIndicator> get indicators; List<LabReport> get reports; List<LabMeasurement> get measurements;
/// Create a copy of LabsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabsStateCopyWith<LabsState> get copyWith => _$LabsStateCopyWithImpl<LabsState>(this as LabsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LabsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabsState&&const DeepCollectionEquality().equals(other.indicators, _this.indicators)&&const DeepCollectionEquality().equals(other.reports, _this.reports)&&const DeepCollectionEquality().equals(other.measurements, _this.measurements));
}


@override
int get hashCode {
  final _this = this as LabsState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.indicators),const DeepCollectionEquality().hash(_this.reports),const DeepCollectionEquality().hash(_this.measurements));
}

@override
String toString() {
  final _this = this as LabsState;
  return 'LabsState(indicators: ${_this.indicators}, reports: ${_this.reports}, measurements: ${_this.measurements})';
}


}

/// @nodoc
abstract mixin class $LabsStateCopyWith<$Res>  {
  factory $LabsStateCopyWith(LabsState value, $Res Function(LabsState) _then) = _$LabsStateCopyWithImpl;
@useResult
$Res call({
 List<LabIndicator> indicators, List<LabReport> reports, List<LabMeasurement> measurements
});




}
/// @nodoc
class _$LabsStateCopyWithImpl<$Res>
    implements $LabsStateCopyWith<$Res> {
  _$LabsStateCopyWithImpl(this._self, this._then);

  final LabsState _self;
  final $Res Function(LabsState) _then;

/// Create a copy of LabsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? indicators = null,Object? reports = null,Object? measurements = null,}) {
  return _then(LabsState(
indicators: null == indicators ? _self.indicators : indicators // ignore: cast_nullable_to_non_nullable
as List<LabIndicator>,reports: null == reports ? _self.reports : reports // ignore: cast_nullable_to_non_nullable
as List<LabReport>,measurements: null == measurements ? _self.measurements : measurements // ignore: cast_nullable_to_non_nullable
as List<LabMeasurement>,
  ));
}

}


/// Adds pattern-matching-related methods to [LabsState].
extension LabsStatePatterns on LabsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabsState value)  $default,){
final _that = this;
switch (_that) {
case _LabsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabsState value)?  $default,){
final _that = this;
switch (_that) {
case _LabsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<LabIndicator> indicators,  List<LabReport> reports,  List<LabMeasurement> measurements)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LabsState() when $default != null:
return $default(_that.indicators,_that.reports,_that.measurements);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<LabIndicator> indicators,  List<LabReport> reports,  List<LabMeasurement> measurements)  $default,) {final _that = this;
switch (_that) {
case _LabsState():
return $default(_that.indicators,_that.reports,_that.measurements);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<LabIndicator> indicators,  List<LabReport> reports,  List<LabMeasurement> measurements)?  $default,) {final _that = this;
switch (_that) {
case _LabsState() when $default != null:
return $default(_that.indicators,_that.reports,_that.measurements);case _:
  return null;

}
}

}

/// @nodoc


class _LabsState implements LabsState {
  const _LabsState({required  List<LabIndicator> indicators, required  List<LabReport> reports, required  List<LabMeasurement> measurements}): _indicators = indicators,_reports = reports,_measurements = measurements;
  

 final  List<LabIndicator> _indicators;
@override List<LabIndicator> get indicators {
  if (_indicators is EqualUnmodifiableListView) return _indicators;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_indicators);
}

 final  List<LabReport> _reports;
@override List<LabReport> get reports {
  if (_reports is EqualUnmodifiableListView) return _reports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reports);
}

 final  List<LabMeasurement> _measurements;
@override List<LabMeasurement> get measurements {
  if (_measurements is EqualUnmodifiableListView) return _measurements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_measurements);
}


/// Create a copy of LabsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabsStateCopyWith<_LabsState> get copyWith => __$LabsStateCopyWithImpl<_LabsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabsState&&const DeepCollectionEquality().equals(other.indicators, _indicators)&&const DeepCollectionEquality().equals(other.reports, _reports)&&const DeepCollectionEquality().equals(other.measurements, _measurements));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_indicators),const DeepCollectionEquality().hash(_reports),const DeepCollectionEquality().hash(_measurements));
}

@override
String toString() {
    return 'LabsState(indicators: $indicators, reports: $reports, measurements: $measurements)';
}


}

/// @nodoc
abstract mixin class _$LabsStateCopyWith<$Res> implements $LabsStateCopyWith<$Res> {
  factory _$LabsStateCopyWith(_LabsState value, $Res Function(_LabsState) _then) = __$LabsStateCopyWithImpl;
@override @useResult
$Res call({
 List<LabIndicator> indicators, List<LabReport> reports, List<LabMeasurement> measurements
});




}
/// @nodoc
class __$LabsStateCopyWithImpl<$Res>
    implements _$LabsStateCopyWith<$Res> {
  __$LabsStateCopyWithImpl(this._self, this._then);

  final _LabsState _self;
  final $Res Function(_LabsState) _then;

/// Create a copy of LabsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? indicators = null,Object? reports = null,Object? measurements = null,}) {
  return _then(_LabsState(
indicators: null == indicators ? _self._indicators : indicators // ignore: cast_nullable_to_non_nullable
as List<LabIndicator>,reports: null == reports ? _self._reports : reports // ignore: cast_nullable_to_non_nullable
as List<LabReport>,measurements: null == measurements ? _self._measurements : measurements // ignore: cast_nullable_to_non_nullable
as List<LabMeasurement>,
  ));
}


}

// dart format on
