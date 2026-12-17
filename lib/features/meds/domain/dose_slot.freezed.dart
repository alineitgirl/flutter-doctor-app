// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dose_slot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DoseSlot {

 Medication get medication; DateTime get date; DoseTime get time; bool get taken;
/// Create a copy of DoseSlot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DoseSlotCopyWith<DoseSlot> get copyWith => _$DoseSlotCopyWithImpl<DoseSlot>(this as DoseSlot, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DoseSlot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DoseSlot&&(identical(other.medication, _this.medication) || other.medication == _this.medication)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.taken, _this.taken) || other.taken == _this.taken));
}


@override
int get hashCode {
  final _this = this as DoseSlot;
  return Object.hash(runtimeType,_this.medication,_this.date,_this.time,_this.taken);
}

@override
String toString() {
  final _this = this as DoseSlot;
  return 'DoseSlot(medication: ${_this.medication}, date: ${_this.date}, time: ${_this.time}, taken: ${_this.taken})';
}


}

/// @nodoc
abstract mixin class $DoseSlotCopyWith<$Res>  {
  factory $DoseSlotCopyWith(DoseSlot value, $Res Function(DoseSlot) _then) = _$DoseSlotCopyWithImpl;
@useResult
$Res call({
 Medication medication, DateTime date, DoseTime time, bool taken
});


$MedicationCopyWith<$Res> get medication;$DoseTimeCopyWith<$Res> get time;

}
/// @nodoc
class _$DoseSlotCopyWithImpl<$Res>
    implements $DoseSlotCopyWith<$Res> {
  _$DoseSlotCopyWithImpl(this._self, this._then);

  final DoseSlot _self;
  final $Res Function(DoseSlot) _then;

/// Create a copy of DoseSlot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? medication = null,Object? date = null,Object? time = null,Object? taken = null,}) {
  return _then(DoseSlot(
medication: null == medication ? _self.medication : medication // ignore: cast_nullable_to_non_nullable
as Medication,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DoseTime,taken: null == taken ? _self.taken : taken // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of DoseSlot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MedicationCopyWith<$Res> get medication {
  
  return $MedicationCopyWith<$Res>(_self.medication, (value) {
    return _then(_self.copyWith(medication: value));
  });
}/// Create a copy of DoseSlot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DoseTimeCopyWith<$Res> get time {
  
  return $DoseTimeCopyWith<$Res>(_self.time, (value) {
    return _then(_self.copyWith(time: value));
  });
}
}


/// Adds pattern-matching-related methods to [DoseSlot].
extension DoseSlotPatterns on DoseSlot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DoseSlot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DoseSlot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DoseSlot value)  $default,){
final _that = this;
switch (_that) {
case _DoseSlot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DoseSlot value)?  $default,){
final _that = this;
switch (_that) {
case _DoseSlot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Medication medication,  DateTime date,  DoseTime time,  bool taken)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DoseSlot() when $default != null:
return $default(_that.medication,_that.date,_that.time,_that.taken);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Medication medication,  DateTime date,  DoseTime time,  bool taken)  $default,) {final _that = this;
switch (_that) {
case _DoseSlot():
return $default(_that.medication,_that.date,_that.time,_that.taken);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Medication medication,  DateTime date,  DoseTime time,  bool taken)?  $default,) {final _that = this;
switch (_that) {
case _DoseSlot() when $default != null:
return $default(_that.medication,_that.date,_that.time,_that.taken);case _:
  return null;

}
}

}

/// @nodoc


class _DoseSlot implements DoseSlot {
  const _DoseSlot({required this.medication, required this.date, required this.time, required this.taken});
  

@override final  Medication medication;
@override final  DateTime date;
@override final  DoseTime time;
@override final  bool taken;

/// Create a copy of DoseSlot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DoseSlotCopyWith<_DoseSlot> get copyWith => __$DoseSlotCopyWithImpl<_DoseSlot>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DoseSlot&&(identical(other.medication, medication) || other.medication == medication)&&(identical(other.date, date) || other.date == date)&&(identical(other.time, time) || other.time == time)&&(identical(other.taken, taken) || other.taken == taken));
}


@override
int get hashCode {
    return Object.hash(runtimeType,medication,date,time,taken);
}

@override
String toString() {
    return 'DoseSlot(medication: $medication, date: $date, time: $time, taken: $taken)';
}


}

/// @nodoc
abstract mixin class _$DoseSlotCopyWith<$Res> implements $DoseSlotCopyWith<$Res> {
  factory _$DoseSlotCopyWith(_DoseSlot value, $Res Function(_DoseSlot) _then) = __$DoseSlotCopyWithImpl;
@override @useResult
$Res call({
 Medication medication, DateTime date, DoseTime time, bool taken
});


@override $MedicationCopyWith<$Res> get medication;@override $DoseTimeCopyWith<$Res> get time;

}
/// @nodoc
class __$DoseSlotCopyWithImpl<$Res>
    implements _$DoseSlotCopyWith<$Res> {
  __$DoseSlotCopyWithImpl(this._self, this._then);

  final _DoseSlot _self;
  final $Res Function(_DoseSlot) _then;

/// Create a copy of DoseSlot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? medication = null,Object? date = null,Object? time = null,Object? taken = null,}) {
  return _then(_DoseSlot(
medication: null == medication ? _self.medication : medication // ignore: cast_nullable_to_non_nullable
as Medication,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DoseTime,taken: null == taken ? _self.taken : taken // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of DoseSlot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MedicationCopyWith<$Res> get medication {
  
  return $MedicationCopyWith<$Res>(_self.medication, (value) {
    return _then(_self.copyWith(medication: value));
  });
}/// Create a copy of DoseSlot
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
