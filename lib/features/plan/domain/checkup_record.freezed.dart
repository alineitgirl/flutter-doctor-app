// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkup_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckupRecord {

 String get ruleId;/// Дата последнего визита (только дата, UTC); `null` — визитов не было.
 DateTime? get lastDoneAt;
/// Create a copy of CheckupRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckupRecordCopyWith<CheckupRecord> get copyWith => _$CheckupRecordCopyWithImpl<CheckupRecord>(this as CheckupRecord, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CheckupRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckupRecord&&(identical(other.ruleId, _this.ruleId) || other.ruleId == _this.ruleId)&&(identical(other.lastDoneAt, _this.lastDoneAt) || other.lastDoneAt == _this.lastDoneAt));
}


@override
int get hashCode {
  final _this = this as CheckupRecord;
  return Object.hash(runtimeType,_this.ruleId,_this.lastDoneAt);
}

@override
String toString() {
  final _this = this as CheckupRecord;
  return 'CheckupRecord(ruleId: ${_this.ruleId}, lastDoneAt: ${_this.lastDoneAt})';
}


}

/// @nodoc
abstract mixin class $CheckupRecordCopyWith<$Res>  {
  factory $CheckupRecordCopyWith(CheckupRecord value, $Res Function(CheckupRecord) _then) = _$CheckupRecordCopyWithImpl;
@useResult
$Res call({
 String ruleId, DateTime? lastDoneAt
});




}
/// @nodoc
class _$CheckupRecordCopyWithImpl<$Res>
    implements $CheckupRecordCopyWith<$Res> {
  _$CheckupRecordCopyWithImpl(this._self, this._then);

  final CheckupRecord _self;
  final $Res Function(CheckupRecord) _then;

/// Create a copy of CheckupRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ruleId = null,Object? lastDoneAt = freezed,}) {
  return _then(CheckupRecord(
ruleId: null == ruleId ? _self.ruleId : ruleId // ignore: cast_nullable_to_non_nullable
as String,lastDoneAt: freezed == lastDoneAt ? _self.lastDoneAt : lastDoneAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckupRecord].
extension CheckupRecordPatterns on CheckupRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckupRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckupRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckupRecord value)  $default,){
final _that = this;
switch (_that) {
case _CheckupRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckupRecord value)?  $default,){
final _that = this;
switch (_that) {
case _CheckupRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String ruleId,  DateTime? lastDoneAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckupRecord() when $default != null:
return $default(_that.ruleId,_that.lastDoneAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String ruleId,  DateTime? lastDoneAt)  $default,) {final _that = this;
switch (_that) {
case _CheckupRecord():
return $default(_that.ruleId,_that.lastDoneAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String ruleId,  DateTime? lastDoneAt)?  $default,) {final _that = this;
switch (_that) {
case _CheckupRecord() when $default != null:
return $default(_that.ruleId,_that.lastDoneAt);case _:
  return null;

}
}

}

/// @nodoc


class _CheckupRecord implements CheckupRecord {
  const _CheckupRecord({required this.ruleId, this.lastDoneAt});
  

@override final  String ruleId;
/// Дата последнего визита (только дата, UTC); `null` — визитов не было.
@override final  DateTime? lastDoneAt;

/// Create a copy of CheckupRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckupRecordCopyWith<_CheckupRecord> get copyWith => __$CheckupRecordCopyWithImpl<_CheckupRecord>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckupRecord&&(identical(other.ruleId, ruleId) || other.ruleId == ruleId)&&(identical(other.lastDoneAt, lastDoneAt) || other.lastDoneAt == lastDoneAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ruleId,lastDoneAt);
}

@override
String toString() {
    return 'CheckupRecord(ruleId: $ruleId, lastDoneAt: $lastDoneAt)';
}


}

/// @nodoc
abstract mixin class _$CheckupRecordCopyWith<$Res> implements $CheckupRecordCopyWith<$Res> {
  factory _$CheckupRecordCopyWith(_CheckupRecord value, $Res Function(_CheckupRecord) _then) = __$CheckupRecordCopyWithImpl;
@override @useResult
$Res call({
 String ruleId, DateTime? lastDoneAt
});




}
/// @nodoc
class __$CheckupRecordCopyWithImpl<$Res>
    implements _$CheckupRecordCopyWith<$Res> {
  __$CheckupRecordCopyWithImpl(this._self, this._then);

  final _CheckupRecord _self;
  final $Res Function(_CheckupRecord) _then;

/// Create a copy of CheckupRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ruleId = null,Object? lastDoneAt = freezed,}) {
  return _then(_CheckupRecord(
ruleId: null == ruleId ? _self.ruleId : ruleId // ignore: cast_nullable_to_non_nullable
as String,lastDoneAt: freezed == lastDoneAt ? _self.lastDoneAt : lastDoneAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
