// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intake_mark.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$IntakeMark {

 String get medicationId;/// День приёма (только дата, UTC).
 DateTime get date; DoseTime get time;
/// Create a copy of IntakeMark
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IntakeMarkCopyWith<IntakeMark> get copyWith => _$IntakeMarkCopyWithImpl<IntakeMark>(this as IntakeMark, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as IntakeMark;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IntakeMark&&(identical(other.medicationId, _this.medicationId) || other.medicationId == _this.medicationId)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.time, _this.time) || other.time == _this.time));
}


@override
int get hashCode {
  final _this = this as IntakeMark;
  return Object.hash(runtimeType,_this.medicationId,_this.date,_this.time);
}

@override
String toString() {
  final _this = this as IntakeMark;
  return 'IntakeMark(medicationId: ${_this.medicationId}, date: ${_this.date}, time: ${_this.time})';
}


}

/// @nodoc
abstract mixin class $IntakeMarkCopyWith<$Res>  {
  factory $IntakeMarkCopyWith(IntakeMark value, $Res Function(IntakeMark) _then) = _$IntakeMarkCopyWithImpl;
@useResult
$Res call({
 String medicationId, DateTime date, DoseTime time
});


$DoseTimeCopyWith<$Res> get time;

}
/// @nodoc
class _$IntakeMarkCopyWithImpl<$Res>
    implements $IntakeMarkCopyWith<$Res> {
  _$IntakeMarkCopyWithImpl(this._self, this._then);

  final IntakeMark _self;
  final $Res Function(IntakeMark) _then;

/// Create a copy of IntakeMark
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? medicationId = null,Object? date = null,Object? time = null,}) {
  return _then(IntakeMark(
medicationId: null == medicationId ? _self.medicationId : medicationId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DoseTime,
  ));
}
/// Create a copy of IntakeMark
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DoseTimeCopyWith<$Res> get time {
  
  return $DoseTimeCopyWith<$Res>(_self.time, (value) {
    return _then(_self.copyWith(time: value));
  });
}
}


/// Adds pattern-matching-related methods to [IntakeMark].
extension IntakeMarkPatterns on IntakeMark {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IntakeMark value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IntakeMark() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IntakeMark value)  $default,){
final _that = this;
switch (_that) {
case _IntakeMark():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IntakeMark value)?  $default,){
final _that = this;
switch (_that) {
case _IntakeMark() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String medicationId,  DateTime date,  DoseTime time)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IntakeMark() when $default != null:
return $default(_that.medicationId,_that.date,_that.time);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String medicationId,  DateTime date,  DoseTime time)  $default,) {final _that = this;
switch (_that) {
case _IntakeMark():
return $default(_that.medicationId,_that.date,_that.time);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String medicationId,  DateTime date,  DoseTime time)?  $default,) {final _that = this;
switch (_that) {
case _IntakeMark() when $default != null:
return $default(_that.medicationId,_that.date,_that.time);case _:
  return null;

}
}

}

/// @nodoc


class _IntakeMark implements IntakeMark {
  const _IntakeMark({required this.medicationId, required this.date, required this.time});
  

@override final  String medicationId;
/// День приёма (только дата, UTC).
@override final  DateTime date;
@override final  DoseTime time;

/// Create a copy of IntakeMark
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IntakeMarkCopyWith<_IntakeMark> get copyWith => __$IntakeMarkCopyWithImpl<_IntakeMark>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IntakeMark&&(identical(other.medicationId, medicationId) || other.medicationId == medicationId)&&(identical(other.date, date) || other.date == date)&&(identical(other.time, time) || other.time == time));
}


@override
int get hashCode {
    return Object.hash(runtimeType,medicationId,date,time);
}

@override
String toString() {
    return 'IntakeMark(medicationId: $medicationId, date: $date, time: $time)';
}


}

/// @nodoc
abstract mixin class _$IntakeMarkCopyWith<$Res> implements $IntakeMarkCopyWith<$Res> {
  factory _$IntakeMarkCopyWith(_IntakeMark value, $Res Function(_IntakeMark) _then) = __$IntakeMarkCopyWithImpl;
@override @useResult
$Res call({
 String medicationId, DateTime date, DoseTime time
});


@override $DoseTimeCopyWith<$Res> get time;

}
/// @nodoc
class __$IntakeMarkCopyWithImpl<$Res>
    implements _$IntakeMarkCopyWith<$Res> {
  __$IntakeMarkCopyWithImpl(this._self, this._then);

  final _IntakeMark _self;
  final $Res Function(_IntakeMark) _then;

/// Create a copy of IntakeMark
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? medicationId = null,Object? date = null,Object? time = null,}) {
  return _then(_IntakeMark(
medicationId: null == medicationId ? _self.medicationId : medicationId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DoseTime,
  ));
}

/// Create a copy of IntakeMark
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DoseTimeCopyWith<$Res> get time {
  
  return $DoseTimeCopyWith<$Res>(_self.time, (value) {
    return _then(_self.copyWith(time: value));
  });
}
}

// dart format on
