// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Visit {

 String get id;/// Дата визита (только дата, UTC).
 DateTime get date;/// Правило плана, к которому относится визит; `null` — вне плана.
 String? get ruleId;/// Название специальности на момент визита («Терапевт»).
 String get specialty; String? get doctor; String? get clinic; String? get conclusion; List<VisitAttachment> get attachments;/// Напоминать о следующем осмотре по правилу плана (макет 10).
 bool get remindNext;
/// Create a copy of Visit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitCopyWith<Visit> get copyWith => _$VisitCopyWithImpl<Visit>(this as Visit, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Visit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Visit&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.ruleId, _this.ruleId) || other.ruleId == _this.ruleId)&&(identical(other.specialty, _this.specialty) || other.specialty == _this.specialty)&&(identical(other.doctor, _this.doctor) || other.doctor == _this.doctor)&&(identical(other.clinic, _this.clinic) || other.clinic == _this.clinic)&&(identical(other.conclusion, _this.conclusion) || other.conclusion == _this.conclusion)&&const DeepCollectionEquality().equals(other.attachments, _this.attachments)&&(identical(other.remindNext, _this.remindNext) || other.remindNext == _this.remindNext));
}


@override
int get hashCode {
  final _this = this as Visit;
  return Object.hash(runtimeType,_this.id,_this.date,_this.ruleId,_this.specialty,_this.doctor,_this.clinic,_this.conclusion,const DeepCollectionEquality().hash(_this.attachments),_this.remindNext);
}

@override
String toString() {
  final _this = this as Visit;
  return 'Visit(id: ${_this.id}, date: ${_this.date}, ruleId: ${_this.ruleId}, specialty: ${_this.specialty}, doctor: ${_this.doctor}, clinic: ${_this.clinic}, conclusion: ${_this.conclusion}, attachments: ${_this.attachments}, remindNext: ${_this.remindNext})';
}


}

/// @nodoc
abstract mixin class $VisitCopyWith<$Res>  {
  factory $VisitCopyWith(Visit value, $Res Function(Visit) _then) = _$VisitCopyWithImpl;
@useResult
$Res call({
 String id, DateTime date, String? ruleId, String specialty, String? doctor, String? clinic, String? conclusion, List<VisitAttachment> attachments, bool remindNext
});




}
/// @nodoc
class _$VisitCopyWithImpl<$Res>
    implements $VisitCopyWith<$Res> {
  _$VisitCopyWithImpl(this._self, this._then);

  final Visit _self;
  final $Res Function(Visit) _then;

/// Create a copy of Visit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? ruleId = freezed,Object? specialty = null,Object? doctor = freezed,Object? clinic = freezed,Object? conclusion = freezed,Object? attachments = null,Object? remindNext = null,}) {
  return _then(Visit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,ruleId: freezed == ruleId ? _self.ruleId : ruleId // ignore: cast_nullable_to_non_nullable
as String?,specialty: null == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as String,doctor: freezed == doctor ? _self.doctor : doctor // ignore: cast_nullable_to_non_nullable
as String?,clinic: freezed == clinic ? _self.clinic : clinic // ignore: cast_nullable_to_non_nullable
as String?,conclusion: freezed == conclusion ? _self.conclusion : conclusion // ignore: cast_nullable_to_non_nullable
as String?,attachments: null == attachments ? _self.attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<VisitAttachment>,remindNext: null == remindNext ? _self.remindNext : remindNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Visit].
extension VisitPatterns on Visit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Visit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Visit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Visit value)  $default,){
final _that = this;
switch (_that) {
case _Visit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Visit value)?  $default,){
final _that = this;
switch (_that) {
case _Visit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime date,  String? ruleId,  String specialty,  String? doctor,  String? clinic,  String? conclusion,  List<VisitAttachment> attachments,  bool remindNext)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Visit() when $default != null:
return $default(_that.id,_that.date,_that.ruleId,_that.specialty,_that.doctor,_that.clinic,_that.conclusion,_that.attachments,_that.remindNext);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime date,  String? ruleId,  String specialty,  String? doctor,  String? clinic,  String? conclusion,  List<VisitAttachment> attachments,  bool remindNext)  $default,) {final _that = this;
switch (_that) {
case _Visit():
return $default(_that.id,_that.date,_that.ruleId,_that.specialty,_that.doctor,_that.clinic,_that.conclusion,_that.attachments,_that.remindNext);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime date,  String? ruleId,  String specialty,  String? doctor,  String? clinic,  String? conclusion,  List<VisitAttachment> attachments,  bool remindNext)?  $default,) {final _that = this;
switch (_that) {
case _Visit() when $default != null:
return $default(_that.id,_that.date,_that.ruleId,_that.specialty,_that.doctor,_that.clinic,_that.conclusion,_that.attachments,_that.remindNext);case _:
  return null;

}
}

}

/// @nodoc


class _Visit extends Visit {
  const _Visit({required this.id, required this.date, this.ruleId, required this.specialty, this.doctor, this.clinic, this.conclusion,  List<VisitAttachment> attachments = const <VisitAttachment>[], this.remindNext = true}): _attachments = attachments,super._();
  

@override final  String id;
/// Дата визита (только дата, UTC).
@override final  DateTime date;
/// Правило плана, к которому относится визит; `null` — вне плана.
@override final  String? ruleId;
/// Название специальности на момент визита («Терапевт»).
@override final  String specialty;
@override final  String? doctor;
@override final  String? clinic;
@override final  String? conclusion;
 final  List<VisitAttachment> _attachments;
@override@JsonKey() List<VisitAttachment> get attachments {
  if (_attachments is EqualUnmodifiableListView) return _attachments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachments);
}

/// Напоминать о следующем осмотре по правилу плана (макет 10).
@override@JsonKey() final  bool remindNext;

/// Create a copy of Visit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisitCopyWith<_Visit> get copyWith => __$VisitCopyWithImpl<_Visit>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Visit&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.ruleId, ruleId) || other.ruleId == ruleId)&&(identical(other.specialty, specialty) || other.specialty == specialty)&&(identical(other.doctor, doctor) || other.doctor == doctor)&&(identical(other.clinic, clinic) || other.clinic == clinic)&&(identical(other.conclusion, conclusion) || other.conclusion == conclusion)&&const DeepCollectionEquality().equals(other.attachments, _attachments)&&(identical(other.remindNext, remindNext) || other.remindNext == remindNext));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,date,ruleId,specialty,doctor,clinic,conclusion,const DeepCollectionEquality().hash(_attachments),remindNext);
}

@override
String toString() {
    return 'Visit(id: $id, date: $date, ruleId: $ruleId, specialty: $specialty, doctor: $doctor, clinic: $clinic, conclusion: $conclusion, attachments: $attachments, remindNext: $remindNext)';
}


}

/// @nodoc
abstract mixin class _$VisitCopyWith<$Res> implements $VisitCopyWith<$Res> {
  factory _$VisitCopyWith(_Visit value, $Res Function(_Visit) _then) = __$VisitCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime date, String? ruleId, String specialty, String? doctor, String? clinic, String? conclusion, List<VisitAttachment> attachments, bool remindNext
});




}
/// @nodoc
class __$VisitCopyWithImpl<$Res>
    implements _$VisitCopyWith<$Res> {
  __$VisitCopyWithImpl(this._self, this._then);

  final _Visit _self;
  final $Res Function(_Visit) _then;

/// Create a copy of Visit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? ruleId = freezed,Object? specialty = null,Object? doctor = freezed,Object? clinic = freezed,Object? conclusion = freezed,Object? attachments = null,Object? remindNext = null,}) {
  return _then(_Visit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,ruleId: freezed == ruleId ? _self.ruleId : ruleId // ignore: cast_nullable_to_non_nullable
as String?,specialty: null == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as String,doctor: freezed == doctor ? _self.doctor : doctor // ignore: cast_nullable_to_non_nullable
as String?,clinic: freezed == clinic ? _self.clinic : clinic // ignore: cast_nullable_to_non_nullable
as String?,conclusion: freezed == conclusion ? _self.conclusion : conclusion // ignore: cast_nullable_to_non_nullable
as String?,attachments: null == attachments ? _self._attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<VisitAttachment>,remindNext: null == remindNext ? _self.remindNext : remindNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$VisitDraft {

 DateTime get date; String? get ruleId; String get specialty; String? get doctor; String? get clinic; String? get conclusion; bool get remindNext;
/// Create a copy of VisitDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitDraftCopyWith<VisitDraft> get copyWith => _$VisitDraftCopyWithImpl<VisitDraft>(this as VisitDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VisitDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitDraft&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.ruleId, _this.ruleId) || other.ruleId == _this.ruleId)&&(identical(other.specialty, _this.specialty) || other.specialty == _this.specialty)&&(identical(other.doctor, _this.doctor) || other.doctor == _this.doctor)&&(identical(other.clinic, _this.clinic) || other.clinic == _this.clinic)&&(identical(other.conclusion, _this.conclusion) || other.conclusion == _this.conclusion)&&(identical(other.remindNext, _this.remindNext) || other.remindNext == _this.remindNext));
}


@override
int get hashCode {
  final _this = this as VisitDraft;
  return Object.hash(runtimeType,_this.date,_this.ruleId,_this.specialty,_this.doctor,_this.clinic,_this.conclusion,_this.remindNext);
}

@override
String toString() {
  final _this = this as VisitDraft;
  return 'VisitDraft(date: ${_this.date}, ruleId: ${_this.ruleId}, specialty: ${_this.specialty}, doctor: ${_this.doctor}, clinic: ${_this.clinic}, conclusion: ${_this.conclusion}, remindNext: ${_this.remindNext})';
}


}

/// @nodoc
abstract mixin class $VisitDraftCopyWith<$Res>  {
  factory $VisitDraftCopyWith(VisitDraft value, $Res Function(VisitDraft) _then) = _$VisitDraftCopyWithImpl;
@useResult
$Res call({
 DateTime date, String? ruleId, String specialty, String? doctor, String? clinic, String? conclusion, bool remindNext
});




}
/// @nodoc
class _$VisitDraftCopyWithImpl<$Res>
    implements $VisitDraftCopyWith<$Res> {
  _$VisitDraftCopyWithImpl(this._self, this._then);

  final VisitDraft _self;
  final $Res Function(VisitDraft) _then;

/// Create a copy of VisitDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? ruleId = freezed,Object? specialty = null,Object? doctor = freezed,Object? clinic = freezed,Object? conclusion = freezed,Object? remindNext = null,}) {
  return _then(VisitDraft(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,ruleId: freezed == ruleId ? _self.ruleId : ruleId // ignore: cast_nullable_to_non_nullable
as String?,specialty: null == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as String,doctor: freezed == doctor ? _self.doctor : doctor // ignore: cast_nullable_to_non_nullable
as String?,clinic: freezed == clinic ? _self.clinic : clinic // ignore: cast_nullable_to_non_nullable
as String?,conclusion: freezed == conclusion ? _self.conclusion : conclusion // ignore: cast_nullable_to_non_nullable
as String?,remindNext: null == remindNext ? _self.remindNext : remindNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [VisitDraft].
extension VisitDraftPatterns on VisitDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VisitDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VisitDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VisitDraft value)  $default,){
final _that = this;
switch (_that) {
case _VisitDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VisitDraft value)?  $default,){
final _that = this;
switch (_that) {
case _VisitDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  String? ruleId,  String specialty,  String? doctor,  String? clinic,  String? conclusion,  bool remindNext)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VisitDraft() when $default != null:
return $default(_that.date,_that.ruleId,_that.specialty,_that.doctor,_that.clinic,_that.conclusion,_that.remindNext);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  String? ruleId,  String specialty,  String? doctor,  String? clinic,  String? conclusion,  bool remindNext)  $default,) {final _that = this;
switch (_that) {
case _VisitDraft():
return $default(_that.date,_that.ruleId,_that.specialty,_that.doctor,_that.clinic,_that.conclusion,_that.remindNext);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  String? ruleId,  String specialty,  String? doctor,  String? clinic,  String? conclusion,  bool remindNext)?  $default,) {final _that = this;
switch (_that) {
case _VisitDraft() when $default != null:
return $default(_that.date,_that.ruleId,_that.specialty,_that.doctor,_that.clinic,_that.conclusion,_that.remindNext);case _:
  return null;

}
}

}

/// @nodoc


class _VisitDraft implements VisitDraft {
  const _VisitDraft({required this.date, this.ruleId, required this.specialty, this.doctor, this.clinic, this.conclusion, this.remindNext = true});
  

@override final  DateTime date;
@override final  String? ruleId;
@override final  String specialty;
@override final  String? doctor;
@override final  String? clinic;
@override final  String? conclusion;
@override@JsonKey() final  bool remindNext;

/// Create a copy of VisitDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisitDraftCopyWith<_VisitDraft> get copyWith => __$VisitDraftCopyWithImpl<_VisitDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisitDraft&&(identical(other.date, date) || other.date == date)&&(identical(other.ruleId, ruleId) || other.ruleId == ruleId)&&(identical(other.specialty, specialty) || other.specialty == specialty)&&(identical(other.doctor, doctor) || other.doctor == doctor)&&(identical(other.clinic, clinic) || other.clinic == clinic)&&(identical(other.conclusion, conclusion) || other.conclusion == conclusion)&&(identical(other.remindNext, remindNext) || other.remindNext == remindNext));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,ruleId,specialty,doctor,clinic,conclusion,remindNext);
}

@override
String toString() {
    return 'VisitDraft(date: $date, ruleId: $ruleId, specialty: $specialty, doctor: $doctor, clinic: $clinic, conclusion: $conclusion, remindNext: $remindNext)';
}


}

/// @nodoc
abstract mixin class _$VisitDraftCopyWith<$Res> implements $VisitDraftCopyWith<$Res> {
  factory _$VisitDraftCopyWith(_VisitDraft value, $Res Function(_VisitDraft) _then) = __$VisitDraftCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, String? ruleId, String specialty, String? doctor, String? clinic, String? conclusion, bool remindNext
});




}
/// @nodoc
class __$VisitDraftCopyWithImpl<$Res>
    implements _$VisitDraftCopyWith<$Res> {
  __$VisitDraftCopyWithImpl(this._self, this._then);

  final _VisitDraft _self;
  final $Res Function(_VisitDraft) _then;

/// Create a copy of VisitDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? ruleId = freezed,Object? specialty = null,Object? doctor = freezed,Object? clinic = freezed,Object? conclusion = freezed,Object? remindNext = null,}) {
  return _then(_VisitDraft(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,ruleId: freezed == ruleId ? _self.ruleId : ruleId // ignore: cast_nullable_to_non_nullable
as String?,specialty: null == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as String,doctor: freezed == doctor ? _self.doctor : doctor // ignore: cast_nullable_to_non_nullable
as String?,clinic: freezed == clinic ? _self.clinic : clinic // ignore: cast_nullable_to_non_nullable
as String?,conclusion: freezed == conclusion ? _self.conclusion : conclusion // ignore: cast_nullable_to_non_nullable
as String?,remindNext: null == remindNext ? _self.remindNext : remindNext // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
