// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkup_rule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckupRule {

 String get id; String get title;/// Ключ иконки; сопоставляется с конкретной иконкой в presentation.
 String get iconKey; int get intervalMonths;
/// Create a copy of CheckupRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckupRuleCopyWith<CheckupRule> get copyWith => _$CheckupRuleCopyWithImpl<CheckupRule>(this as CheckupRule, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CheckupRule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckupRule&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.iconKey, _this.iconKey) || other.iconKey == _this.iconKey)&&(identical(other.intervalMonths, _this.intervalMonths) || other.intervalMonths == _this.intervalMonths));
}


@override
int get hashCode {
  final _this = this as CheckupRule;
  return Object.hash(runtimeType,_this.id,_this.title,_this.iconKey,_this.intervalMonths);
}

@override
String toString() {
  final _this = this as CheckupRule;
  return 'CheckupRule(id: ${_this.id}, title: ${_this.title}, iconKey: ${_this.iconKey}, intervalMonths: ${_this.intervalMonths})';
}


}

/// @nodoc
abstract mixin class $CheckupRuleCopyWith<$Res>  {
  factory $CheckupRuleCopyWith(CheckupRule value, $Res Function(CheckupRule) _then) = _$CheckupRuleCopyWithImpl;
@useResult
$Res call({
 String id, String title, String iconKey, int intervalMonths
});




}
/// @nodoc
class _$CheckupRuleCopyWithImpl<$Res>
    implements $CheckupRuleCopyWith<$Res> {
  _$CheckupRuleCopyWithImpl(this._self, this._then);

  final CheckupRule _self;
  final $Res Function(CheckupRule) _then;

/// Create a copy of CheckupRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? iconKey = null,Object? intervalMonths = null,}) {
  return _then(CheckupRule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,intervalMonths: null == intervalMonths ? _self.intervalMonths : intervalMonths // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckupRule].
extension CheckupRulePatterns on CheckupRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckupRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckupRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckupRule value)  $default,){
final _that = this;
switch (_that) {
case _CheckupRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckupRule value)?  $default,){
final _that = this;
switch (_that) {
case _CheckupRule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String iconKey,  int intervalMonths)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckupRule() when $default != null:
return $default(_that.id,_that.title,_that.iconKey,_that.intervalMonths);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String iconKey,  int intervalMonths)  $default,) {final _that = this;
switch (_that) {
case _CheckupRule():
return $default(_that.id,_that.title,_that.iconKey,_that.intervalMonths);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String iconKey,  int intervalMonths)?  $default,) {final _that = this;
switch (_that) {
case _CheckupRule() when $default != null:
return $default(_that.id,_that.title,_that.iconKey,_that.intervalMonths);case _:
  return null;

}
}

}

/// @nodoc


class _CheckupRule implements CheckupRule {
  const _CheckupRule({required this.id, required this.title, required this.iconKey, required this.intervalMonths});
  

@override final  String id;
@override final  String title;
/// Ключ иконки; сопоставляется с конкретной иконкой в presentation.
@override final  String iconKey;
@override final  int intervalMonths;

/// Create a copy of CheckupRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckupRuleCopyWith<_CheckupRule> get copyWith => __$CheckupRuleCopyWithImpl<_CheckupRule>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckupRule&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey)&&(identical(other.intervalMonths, intervalMonths) || other.intervalMonths == intervalMonths));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,iconKey,intervalMonths);
}

@override
String toString() {
    return 'CheckupRule(id: $id, title: $title, iconKey: $iconKey, intervalMonths: $intervalMonths)';
}


}

/// @nodoc
abstract mixin class _$CheckupRuleCopyWith<$Res> implements $CheckupRuleCopyWith<$Res> {
  factory _$CheckupRuleCopyWith(_CheckupRule value, $Res Function(_CheckupRule) _then) = __$CheckupRuleCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String iconKey, int intervalMonths
});




}
/// @nodoc
class __$CheckupRuleCopyWithImpl<$Res>
    implements _$CheckupRuleCopyWith<$Res> {
  __$CheckupRuleCopyWithImpl(this._self, this._then);

  final _CheckupRule _self;
  final $Res Function(_CheckupRule) _then;

/// Create a copy of CheckupRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? iconKey = null,Object? intervalMonths = null,}) {
  return _then(_CheckupRule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,iconKey: null == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String,intervalMonths: null == intervalMonths ? _self.intervalMonths : intervalMonths // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
