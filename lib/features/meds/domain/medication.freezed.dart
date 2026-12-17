// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'medication.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Medication {

 String get id; String get name;/// «1 капсула», «2 таблетки».
 String get dosage;/// «после еды»; необязательно.
 String? get instruction; List<DoseTime> get times;/// Дата начала (только дата, UTC).
 DateTime get startDate;/// Длительность курса в днях; `null` — постоянный приём.
 int? get durationDays;
/// Create a copy of Medication
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MedicationCopyWith<Medication> get copyWith => _$MedicationCopyWithImpl<Medication>(this as Medication, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Medication;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Medication&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.dosage, _this.dosage) || other.dosage == _this.dosage)&&(identical(other.instruction, _this.instruction) || other.instruction == _this.instruction)&&const DeepCollectionEquality().equals(other.times, _this.times)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.durationDays, _this.durationDays) || other.durationDays == _this.durationDays));
}


@override
int get hashCode {
  final _this = this as Medication;
  return Object.hash(runtimeType,_this.id,_this.name,_this.dosage,_this.instruction,const DeepCollectionEquality().hash(_this.times),_this.startDate,_this.durationDays);
}

@override
String toString() {
  final _this = this as Medication;
  return 'Medication(id: ${_this.id}, name: ${_this.name}, dosage: ${_this.dosage}, instruction: ${_this.instruction}, times: ${_this.times}, startDate: ${_this.startDate}, durationDays: ${_this.durationDays})';
}


}

/// @nodoc
abstract mixin class $MedicationCopyWith<$Res>  {
  factory $MedicationCopyWith(Medication value, $Res Function(Medication) _then) = _$MedicationCopyWithImpl;
@useResult
$Res call({
 String id, String name, String dosage, String? instruction, List<DoseTime> times, DateTime startDate, int? durationDays
});




}
/// @nodoc
class _$MedicationCopyWithImpl<$Res>
    implements $MedicationCopyWith<$Res> {
  _$MedicationCopyWithImpl(this._self, this._then);

  final Medication _self;
  final $Res Function(Medication) _then;

/// Create a copy of Medication
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? dosage = null,Object? instruction = freezed,Object? times = null,Object? startDate = null,Object? durationDays = freezed,}) {
  return _then(Medication(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,dosage: null == dosage ? _self.dosage : dosage // ignore: cast_nullable_to_non_nullable
as String,instruction: freezed == instruction ? _self.instruction : instruction // ignore: cast_nullable_to_non_nullable
as String?,times: null == times ? _self.times : times // ignore: cast_nullable_to_non_nullable
as List<DoseTime>,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,durationDays: freezed == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Medication].
extension MedicationPatterns on Medication {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Medication value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Medication() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Medication value)  $default,){
final _that = this;
switch (_that) {
case _Medication():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Medication value)?  $default,){
final _that = this;
switch (_that) {
case _Medication() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String dosage,  String? instruction,  List<DoseTime> times,  DateTime startDate,  int? durationDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Medication() when $default != null:
return $default(_that.id,_that.name,_that.dosage,_that.instruction,_that.times,_that.startDate,_that.durationDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String dosage,  String? instruction,  List<DoseTime> times,  DateTime startDate,  int? durationDays)  $default,) {final _that = this;
switch (_that) {
case _Medication():
return $default(_that.id,_that.name,_that.dosage,_that.instruction,_that.times,_that.startDate,_that.durationDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String dosage,  String? instruction,  List<DoseTime> times,  DateTime startDate,  int? durationDays)?  $default,) {final _that = this;
switch (_that) {
case _Medication() when $default != null:
return $default(_that.id,_that.name,_that.dosage,_that.instruction,_that.times,_that.startDate,_that.durationDays);case _:
  return null;

}
}

}

/// @nodoc


class _Medication extends Medication {
  const _Medication({required this.id, required this.name, required this.dosage, this.instruction, required  List<DoseTime> times, required this.startDate, this.durationDays}): _times = times,super._();
  

@override final  String id;
@override final  String name;
/// «1 капсула», «2 таблетки».
@override final  String dosage;
/// «после еды»; необязательно.
@override final  String? instruction;
 final  List<DoseTime> _times;
@override List<DoseTime> get times {
  if (_times is EqualUnmodifiableListView) return _times;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_times);
}

/// Дата начала (только дата, UTC).
@override final  DateTime startDate;
/// Длительность курса в днях; `null` — постоянный приём.
@override final  int? durationDays;

/// Create a copy of Medication
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MedicationCopyWith<_Medication> get copyWith => __$MedicationCopyWithImpl<_Medication>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Medication&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.dosage, dosage) || other.dosage == dosage)&&(identical(other.instruction, instruction) || other.instruction == instruction)&&const DeepCollectionEquality().equals(other.times, _times)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,dosage,instruction,const DeepCollectionEquality().hash(_times),startDate,durationDays);
}

@override
String toString() {
    return 'Medication(id: $id, name: $name, dosage: $dosage, instruction: $instruction, times: $times, startDate: $startDate, durationDays: $durationDays)';
}


}

/// @nodoc
abstract mixin class _$MedicationCopyWith<$Res> implements $MedicationCopyWith<$Res> {
  factory _$MedicationCopyWith(_Medication value, $Res Function(_Medication) _then) = __$MedicationCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String dosage, String? instruction, List<DoseTime> times, DateTime startDate, int? durationDays
});




}
/// @nodoc
class __$MedicationCopyWithImpl<$Res>
    implements _$MedicationCopyWith<$Res> {
  __$MedicationCopyWithImpl(this._self, this._then);

  final _Medication _self;
  final $Res Function(_Medication) _then;

/// Create a copy of Medication
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? dosage = null,Object? instruction = freezed,Object? times = null,Object? startDate = null,Object? durationDays = freezed,}) {
  return _then(_Medication(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,dosage: null == dosage ? _self.dosage : dosage // ignore: cast_nullable_to_non_nullable
as String,instruction: freezed == instruction ? _self.instruction : instruction // ignore: cast_nullable_to_non_nullable
as String?,times: null == times ? _self._times : times // ignore: cast_nullable_to_non_nullable
as List<DoseTime>,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,durationDays: freezed == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$MedicationDraft {

 String get name; String get dosage; String? get instruction; List<DoseTime> get times; DateTime get startDate; int? get durationDays;
/// Create a copy of MedicationDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MedicationDraftCopyWith<MedicationDraft> get copyWith => _$MedicationDraftCopyWithImpl<MedicationDraft>(this as MedicationDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MedicationDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MedicationDraft&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.dosage, _this.dosage) || other.dosage == _this.dosage)&&(identical(other.instruction, _this.instruction) || other.instruction == _this.instruction)&&const DeepCollectionEquality().equals(other.times, _this.times)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.durationDays, _this.durationDays) || other.durationDays == _this.durationDays));
}


@override
int get hashCode {
  final _this = this as MedicationDraft;
  return Object.hash(runtimeType,_this.name,_this.dosage,_this.instruction,const DeepCollectionEquality().hash(_this.times),_this.startDate,_this.durationDays);
}

@override
String toString() {
  final _this = this as MedicationDraft;
  return 'MedicationDraft(name: ${_this.name}, dosage: ${_this.dosage}, instruction: ${_this.instruction}, times: ${_this.times}, startDate: ${_this.startDate}, durationDays: ${_this.durationDays})';
}


}

/// @nodoc
abstract mixin class $MedicationDraftCopyWith<$Res>  {
  factory $MedicationDraftCopyWith(MedicationDraft value, $Res Function(MedicationDraft) _then) = _$MedicationDraftCopyWithImpl;
@useResult
$Res call({
 String name, String dosage, String? instruction, List<DoseTime> times, DateTime startDate, int? durationDays
});




}
/// @nodoc
class _$MedicationDraftCopyWithImpl<$Res>
    implements $MedicationDraftCopyWith<$Res> {
  _$MedicationDraftCopyWithImpl(this._self, this._then);

  final MedicationDraft _self;
  final $Res Function(MedicationDraft) _then;

/// Create a copy of MedicationDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? dosage = null,Object? instruction = freezed,Object? times = null,Object? startDate = null,Object? durationDays = freezed,}) {
  return _then(MedicationDraft(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,dosage: null == dosage ? _self.dosage : dosage // ignore: cast_nullable_to_non_nullable
as String,instruction: freezed == instruction ? _self.instruction : instruction // ignore: cast_nullable_to_non_nullable
as String?,times: null == times ? _self.times : times // ignore: cast_nullable_to_non_nullable
as List<DoseTime>,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,durationDays: freezed == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [MedicationDraft].
extension MedicationDraftPatterns on MedicationDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MedicationDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MedicationDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MedicationDraft value)  $default,){
final _that = this;
switch (_that) {
case _MedicationDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MedicationDraft value)?  $default,){
final _that = this;
switch (_that) {
case _MedicationDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String dosage,  String? instruction,  List<DoseTime> times,  DateTime startDate,  int? durationDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MedicationDraft() when $default != null:
return $default(_that.name,_that.dosage,_that.instruction,_that.times,_that.startDate,_that.durationDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String dosage,  String? instruction,  List<DoseTime> times,  DateTime startDate,  int? durationDays)  $default,) {final _that = this;
switch (_that) {
case _MedicationDraft():
return $default(_that.name,_that.dosage,_that.instruction,_that.times,_that.startDate,_that.durationDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String dosage,  String? instruction,  List<DoseTime> times,  DateTime startDate,  int? durationDays)?  $default,) {final _that = this;
switch (_that) {
case _MedicationDraft() when $default != null:
return $default(_that.name,_that.dosage,_that.instruction,_that.times,_that.startDate,_that.durationDays);case _:
  return null;

}
}

}

/// @nodoc


class _MedicationDraft implements MedicationDraft {
  const _MedicationDraft({required this.name, required this.dosage, this.instruction, required  List<DoseTime> times, required this.startDate, this.durationDays}): _times = times;
  

@override final  String name;
@override final  String dosage;
@override final  String? instruction;
 final  List<DoseTime> _times;
@override List<DoseTime> get times {
  if (_times is EqualUnmodifiableListView) return _times;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_times);
}

@override final  DateTime startDate;
@override final  int? durationDays;

/// Create a copy of MedicationDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MedicationDraftCopyWith<_MedicationDraft> get copyWith => __$MedicationDraftCopyWithImpl<_MedicationDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MedicationDraft&&(identical(other.name, name) || other.name == name)&&(identical(other.dosage, dosage) || other.dosage == dosage)&&(identical(other.instruction, instruction) || other.instruction == instruction)&&const DeepCollectionEquality().equals(other.times, _times)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.durationDays, durationDays) || other.durationDays == durationDays));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,dosage,instruction,const DeepCollectionEquality().hash(_times),startDate,durationDays);
}

@override
String toString() {
    return 'MedicationDraft(name: $name, dosage: $dosage, instruction: $instruction, times: $times, startDate: $startDate, durationDays: $durationDays)';
}


}

/// @nodoc
abstract mixin class _$MedicationDraftCopyWith<$Res> implements $MedicationDraftCopyWith<$Res> {
  factory _$MedicationDraftCopyWith(_MedicationDraft value, $Res Function(_MedicationDraft) _then) = __$MedicationDraftCopyWithImpl;
@override @useResult
$Res call({
 String name, String dosage, String? instruction, List<DoseTime> times, DateTime startDate, int? durationDays
});




}
/// @nodoc
class __$MedicationDraftCopyWithImpl<$Res>
    implements _$MedicationDraftCopyWith<$Res> {
  __$MedicationDraftCopyWithImpl(this._self, this._then);

  final _MedicationDraft _self;
  final $Res Function(_MedicationDraft) _then;

/// Create a copy of MedicationDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? dosage = null,Object? instruction = freezed,Object? times = null,Object? startDate = null,Object? durationDays = freezed,}) {
  return _then(_MedicationDraft(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,dosage: null == dosage ? _self.dosage : dosage // ignore: cast_nullable_to_non_nullable
as String,instruction: freezed == instruction ? _self.instruction : instruction // ignore: cast_nullable_to_non_nullable
as String?,times: null == times ? _self._times : times // ignore: cast_nullable_to_non_nullable
as List<DoseTime>,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,durationDays: freezed == durationDays ? _self.durationDays : durationDays // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
