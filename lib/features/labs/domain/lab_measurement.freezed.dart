// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lab_measurement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LabMeasurement {

 String get id; String get indicatorId; double get value;/// Дата сдачи анализа (только дата, UTC).
 DateTime get takenAt;/// Бланк, из которого значение; `null` — введено вручную.
 String? get reportId;
/// Create a copy of LabMeasurement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabMeasurementCopyWith<LabMeasurement> get copyWith => _$LabMeasurementCopyWithImpl<LabMeasurement>(this as LabMeasurement, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LabMeasurement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabMeasurement&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.indicatorId, _this.indicatorId) || other.indicatorId == _this.indicatorId)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.takenAt, _this.takenAt) || other.takenAt == _this.takenAt)&&(identical(other.reportId, _this.reportId) || other.reportId == _this.reportId));
}


@override
int get hashCode {
  final _this = this as LabMeasurement;
  return Object.hash(runtimeType,_this.id,_this.indicatorId,_this.value,_this.takenAt,_this.reportId);
}

@override
String toString() {
  final _this = this as LabMeasurement;
  return 'LabMeasurement(id: ${_this.id}, indicatorId: ${_this.indicatorId}, value: ${_this.value}, takenAt: ${_this.takenAt}, reportId: ${_this.reportId})';
}


}

/// @nodoc
abstract mixin class $LabMeasurementCopyWith<$Res>  {
  factory $LabMeasurementCopyWith(LabMeasurement value, $Res Function(LabMeasurement) _then) = _$LabMeasurementCopyWithImpl;
@useResult
$Res call({
 String id, String indicatorId, double value, DateTime takenAt, String? reportId
});




}
/// @nodoc
class _$LabMeasurementCopyWithImpl<$Res>
    implements $LabMeasurementCopyWith<$Res> {
  _$LabMeasurementCopyWithImpl(this._self, this._then);

  final LabMeasurement _self;
  final $Res Function(LabMeasurement) _then;

/// Create a copy of LabMeasurement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? indicatorId = null,Object? value = null,Object? takenAt = null,Object? reportId = freezed,}) {
  return _then(LabMeasurement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,indicatorId: null == indicatorId ? _self.indicatorId : indicatorId // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,takenAt: null == takenAt ? _self.takenAt : takenAt // ignore: cast_nullable_to_non_nullable
as DateTime,reportId: freezed == reportId ? _self.reportId : reportId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LabMeasurement].
extension LabMeasurementPatterns on LabMeasurement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabMeasurement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabMeasurement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabMeasurement value)  $default,){
final _that = this;
switch (_that) {
case _LabMeasurement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabMeasurement value)?  $default,){
final _that = this;
switch (_that) {
case _LabMeasurement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String indicatorId,  double value,  DateTime takenAt,  String? reportId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LabMeasurement() when $default != null:
return $default(_that.id,_that.indicatorId,_that.value,_that.takenAt,_that.reportId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String indicatorId,  double value,  DateTime takenAt,  String? reportId)  $default,) {final _that = this;
switch (_that) {
case _LabMeasurement():
return $default(_that.id,_that.indicatorId,_that.value,_that.takenAt,_that.reportId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String indicatorId,  double value,  DateTime takenAt,  String? reportId)?  $default,) {final _that = this;
switch (_that) {
case _LabMeasurement() when $default != null:
return $default(_that.id,_that.indicatorId,_that.value,_that.takenAt,_that.reportId);case _:
  return null;

}
}

}

/// @nodoc


class _LabMeasurement implements LabMeasurement {
  const _LabMeasurement({required this.id, required this.indicatorId, required this.value, required this.takenAt, this.reportId});
  

@override final  String id;
@override final  String indicatorId;
@override final  double value;
/// Дата сдачи анализа (только дата, UTC).
@override final  DateTime takenAt;
/// Бланк, из которого значение; `null` — введено вручную.
@override final  String? reportId;

/// Create a copy of LabMeasurement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabMeasurementCopyWith<_LabMeasurement> get copyWith => __$LabMeasurementCopyWithImpl<_LabMeasurement>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabMeasurement&&(identical(other.id, id) || other.id == id)&&(identical(other.indicatorId, indicatorId) || other.indicatorId == indicatorId)&&(identical(other.value, value) || other.value == value)&&(identical(other.takenAt, takenAt) || other.takenAt == takenAt)&&(identical(other.reportId, reportId) || other.reportId == reportId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,indicatorId,value,takenAt,reportId);
}

@override
String toString() {
    return 'LabMeasurement(id: $id, indicatorId: $indicatorId, value: $value, takenAt: $takenAt, reportId: $reportId)';
}


}

/// @nodoc
abstract mixin class _$LabMeasurementCopyWith<$Res> implements $LabMeasurementCopyWith<$Res> {
  factory _$LabMeasurementCopyWith(_LabMeasurement value, $Res Function(_LabMeasurement) _then) = __$LabMeasurementCopyWithImpl;
@override @useResult
$Res call({
 String id, String indicatorId, double value, DateTime takenAt, String? reportId
});




}
/// @nodoc
class __$LabMeasurementCopyWithImpl<$Res>
    implements _$LabMeasurementCopyWith<$Res> {
  __$LabMeasurementCopyWithImpl(this._self, this._then);

  final _LabMeasurement _self;
  final $Res Function(_LabMeasurement) _then;

/// Create a copy of LabMeasurement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? indicatorId = null,Object? value = null,Object? takenAt = null,Object? reportId = freezed,}) {
  return _then(_LabMeasurement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,indicatorId: null == indicatorId ? _self.indicatorId : indicatorId // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,takenAt: null == takenAt ? _self.takenAt : takenAt // ignore: cast_nullable_to_non_nullable
as DateTime,reportId: freezed == reportId ? _self.reportId : reportId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$LabReport {

 String get id; String get title; DateTime get takenAt;
/// Create a copy of LabReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabReportCopyWith<LabReport> get copyWith => _$LabReportCopyWithImpl<LabReport>(this as LabReport, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LabReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabReport&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.takenAt, _this.takenAt) || other.takenAt == _this.takenAt));
}


@override
int get hashCode {
  final _this = this as LabReport;
  return Object.hash(runtimeType,_this.id,_this.title,_this.takenAt);
}

@override
String toString() {
  final _this = this as LabReport;
  return 'LabReport(id: ${_this.id}, title: ${_this.title}, takenAt: ${_this.takenAt})';
}


}

/// @nodoc
abstract mixin class $LabReportCopyWith<$Res>  {
  factory $LabReportCopyWith(LabReport value, $Res Function(LabReport) _then) = _$LabReportCopyWithImpl;
@useResult
$Res call({
 String id, String title, DateTime takenAt
});




}
/// @nodoc
class _$LabReportCopyWithImpl<$Res>
    implements $LabReportCopyWith<$Res> {
  _$LabReportCopyWithImpl(this._self, this._then);

  final LabReport _self;
  final $Res Function(LabReport) _then;

/// Create a copy of LabReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? takenAt = null,}) {
  return _then(LabReport(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,takenAt: null == takenAt ? _self.takenAt : takenAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [LabReport].
extension LabReportPatterns on LabReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabReport value)  $default,){
final _that = this;
switch (_that) {
case _LabReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabReport value)?  $default,){
final _that = this;
switch (_that) {
case _LabReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  DateTime takenAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LabReport() when $default != null:
return $default(_that.id,_that.title,_that.takenAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  DateTime takenAt)  $default,) {final _that = this;
switch (_that) {
case _LabReport():
return $default(_that.id,_that.title,_that.takenAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  DateTime takenAt)?  $default,) {final _that = this;
switch (_that) {
case _LabReport() when $default != null:
return $default(_that.id,_that.title,_that.takenAt);case _:
  return null;

}
}

}

/// @nodoc


class _LabReport implements LabReport {
  const _LabReport({required this.id, required this.title, required this.takenAt});
  

@override final  String id;
@override final  String title;
@override final  DateTime takenAt;

/// Create a copy of LabReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabReportCopyWith<_LabReport> get copyWith => __$LabReportCopyWithImpl<_LabReport>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabReport&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.takenAt, takenAt) || other.takenAt == takenAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,takenAt);
}

@override
String toString() {
    return 'LabReport(id: $id, title: $title, takenAt: $takenAt)';
}


}

/// @nodoc
abstract mixin class _$LabReportCopyWith<$Res> implements $LabReportCopyWith<$Res> {
  factory _$LabReportCopyWith(_LabReport value, $Res Function(_LabReport) _then) = __$LabReportCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, DateTime takenAt
});




}
/// @nodoc
class __$LabReportCopyWithImpl<$Res>
    implements _$LabReportCopyWith<$Res> {
  __$LabReportCopyWithImpl(this._self, this._then);

  final _LabReport _self;
  final $Res Function(_LabReport) _then;

/// Create a copy of LabReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? takenAt = null,}) {
  return _then(_LabReport(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,takenAt: null == takenAt ? _self.takenAt : takenAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
