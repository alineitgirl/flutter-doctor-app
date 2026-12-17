// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lab_indicator.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LabIndicator {

 String get id; String get name; String get unit;/// Нижняя граница нормы; `null` — не ограничена.
 double? get refLow;/// Верхняя граница нормы; `null` — не ограничена.
 double? get refHigh;
/// Create a copy of LabIndicator
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LabIndicatorCopyWith<LabIndicator> get copyWith => _$LabIndicatorCopyWithImpl<LabIndicator>(this as LabIndicator, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LabIndicator;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LabIndicator&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.refLow, _this.refLow) || other.refLow == _this.refLow)&&(identical(other.refHigh, _this.refHigh) || other.refHigh == _this.refHigh));
}


@override
int get hashCode {
  final _this = this as LabIndicator;
  return Object.hash(runtimeType,_this.id,_this.name,_this.unit,_this.refLow,_this.refHigh);
}

@override
String toString() {
  final _this = this as LabIndicator;
  return 'LabIndicator(id: ${_this.id}, name: ${_this.name}, unit: ${_this.unit}, refLow: ${_this.refLow}, refHigh: ${_this.refHigh})';
}


}

/// @nodoc
abstract mixin class $LabIndicatorCopyWith<$Res>  {
  factory $LabIndicatorCopyWith(LabIndicator value, $Res Function(LabIndicator) _then) = _$LabIndicatorCopyWithImpl;
@useResult
$Res call({
 String id, String name, String unit, double? refLow, double? refHigh
});




}
/// @nodoc
class _$LabIndicatorCopyWithImpl<$Res>
    implements $LabIndicatorCopyWith<$Res> {
  _$LabIndicatorCopyWithImpl(this._self, this._then);

  final LabIndicator _self;
  final $Res Function(LabIndicator) _then;

/// Create a copy of LabIndicator
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? unit = null,Object? refLow = freezed,Object? refHigh = freezed,}) {
  return _then(LabIndicator(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,refLow: freezed == refLow ? _self.refLow : refLow // ignore: cast_nullable_to_non_nullable
as double?,refHigh: freezed == refHigh ? _self.refHigh : refHigh // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [LabIndicator].
extension LabIndicatorPatterns on LabIndicator {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LabIndicator value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LabIndicator() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LabIndicator value)  $default,){
final _that = this;
switch (_that) {
case _LabIndicator():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LabIndicator value)?  $default,){
final _that = this;
switch (_that) {
case _LabIndicator() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String unit,  double? refLow,  double? refHigh)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LabIndicator() when $default != null:
return $default(_that.id,_that.name,_that.unit,_that.refLow,_that.refHigh);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String unit,  double? refLow,  double? refHigh)  $default,) {final _that = this;
switch (_that) {
case _LabIndicator():
return $default(_that.id,_that.name,_that.unit,_that.refLow,_that.refHigh);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String unit,  double? refLow,  double? refHigh)?  $default,) {final _that = this;
switch (_that) {
case _LabIndicator() when $default != null:
return $default(_that.id,_that.name,_that.unit,_that.refLow,_that.refHigh);case _:
  return null;

}
}

}

/// @nodoc


class _LabIndicator implements LabIndicator {
  const _LabIndicator({required this.id, required this.name, required this.unit, this.refLow, this.refHigh});
  

@override final  String id;
@override final  String name;
@override final  String unit;
/// Нижняя граница нормы; `null` — не ограничена.
@override final  double? refLow;
/// Верхняя граница нормы; `null` — не ограничена.
@override final  double? refHigh;

/// Create a copy of LabIndicator
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LabIndicatorCopyWith<_LabIndicator> get copyWith => __$LabIndicatorCopyWithImpl<_LabIndicator>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LabIndicator&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.refLow, refLow) || other.refLow == refLow)&&(identical(other.refHigh, refHigh) || other.refHigh == refHigh));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,unit,refLow,refHigh);
}

@override
String toString() {
    return 'LabIndicator(id: $id, name: $name, unit: $unit, refLow: $refLow, refHigh: $refHigh)';
}


}

/// @nodoc
abstract mixin class _$LabIndicatorCopyWith<$Res> implements $LabIndicatorCopyWith<$Res> {
  factory _$LabIndicatorCopyWith(_LabIndicator value, $Res Function(_LabIndicator) _then) = __$LabIndicatorCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String unit, double? refLow, double? refHigh
});




}
/// @nodoc
class __$LabIndicatorCopyWithImpl<$Res>
    implements _$LabIndicatorCopyWith<$Res> {
  __$LabIndicatorCopyWithImpl(this._self, this._then);

  final _LabIndicator _self;
  final $Res Function(_LabIndicator) _then;

/// Create a copy of LabIndicator
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? unit = null,Object? refLow = freezed,Object? refHigh = freezed,}) {
  return _then(_LabIndicator(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,refLow: freezed == refLow ? _self.refLow : refLow // ignore: cast_nullable_to_non_nullable
as double?,refHigh: freezed == refHigh ? _self.refHigh : refHigh // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
