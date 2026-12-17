// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plan_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlanItem {

 CheckupRule get rule; PlanStatus get status; DateTime? get lastDoneAt; DateTime? get nextDue;/// Дней до [nextDue] (отрицательное — просрочено); `null` без визитов.
 int? get daysUntilDue;/// Полных месяцев с последнего визита; `null` без визитов.
 int? get monthsSinceLast;
/// Create a copy of PlanItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanItemCopyWith<PlanItem> get copyWith => _$PlanItemCopyWithImpl<PlanItem>(this as PlanItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlanItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanItem&&(identical(other.rule, _this.rule) || other.rule == _this.rule)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.lastDoneAt, _this.lastDoneAt) || other.lastDoneAt == _this.lastDoneAt)&&(identical(other.nextDue, _this.nextDue) || other.nextDue == _this.nextDue)&&(identical(other.daysUntilDue, _this.daysUntilDue) || other.daysUntilDue == _this.daysUntilDue)&&(identical(other.monthsSinceLast, _this.monthsSinceLast) || other.monthsSinceLast == _this.monthsSinceLast));
}


@override
int get hashCode {
  final _this = this as PlanItem;
  return Object.hash(runtimeType,_this.rule,_this.status,_this.lastDoneAt,_this.nextDue,_this.daysUntilDue,_this.monthsSinceLast);
}

@override
String toString() {
  final _this = this as PlanItem;
  return 'PlanItem(rule: ${_this.rule}, status: ${_this.status}, lastDoneAt: ${_this.lastDoneAt}, nextDue: ${_this.nextDue}, daysUntilDue: ${_this.daysUntilDue}, monthsSinceLast: ${_this.monthsSinceLast})';
}


}

/// @nodoc
abstract mixin class $PlanItemCopyWith<$Res>  {
  factory $PlanItemCopyWith(PlanItem value, $Res Function(PlanItem) _then) = _$PlanItemCopyWithImpl;
@useResult
$Res call({
 CheckupRule rule, PlanStatus status, DateTime? lastDoneAt, DateTime? nextDue, int? daysUntilDue, int? monthsSinceLast
});


$CheckupRuleCopyWith<$Res> get rule;

}
/// @nodoc
class _$PlanItemCopyWithImpl<$Res>
    implements $PlanItemCopyWith<$Res> {
  _$PlanItemCopyWithImpl(this._self, this._then);

  final PlanItem _self;
  final $Res Function(PlanItem) _then;

/// Create a copy of PlanItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rule = null,Object? status = null,Object? lastDoneAt = freezed,Object? nextDue = freezed,Object? daysUntilDue = freezed,Object? monthsSinceLast = freezed,}) {
  return _then(PlanItem(
rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as CheckupRule,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PlanStatus,lastDoneAt: freezed == lastDoneAt ? _self.lastDoneAt : lastDoneAt // ignore: cast_nullable_to_non_nullable
as DateTime?,nextDue: freezed == nextDue ? _self.nextDue : nextDue // ignore: cast_nullable_to_non_nullable
as DateTime?,daysUntilDue: freezed == daysUntilDue ? _self.daysUntilDue : daysUntilDue // ignore: cast_nullable_to_non_nullable
as int?,monthsSinceLast: freezed == monthsSinceLast ? _self.monthsSinceLast : monthsSinceLast // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of PlanItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckupRuleCopyWith<$Res> get rule {
  
  return $CheckupRuleCopyWith<$Res>(_self.rule, (value) {
    return _then(_self.copyWith(rule: value));
  });
}
}


/// Adds pattern-matching-related methods to [PlanItem].
extension PlanItemPatterns on PlanItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlanItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlanItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlanItem value)  $default,){
final _that = this;
switch (_that) {
case _PlanItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlanItem value)?  $default,){
final _that = this;
switch (_that) {
case _PlanItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CheckupRule rule,  PlanStatus status,  DateTime? lastDoneAt,  DateTime? nextDue,  int? daysUntilDue,  int? monthsSinceLast)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlanItem() when $default != null:
return $default(_that.rule,_that.status,_that.lastDoneAt,_that.nextDue,_that.daysUntilDue,_that.monthsSinceLast);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CheckupRule rule,  PlanStatus status,  DateTime? lastDoneAt,  DateTime? nextDue,  int? daysUntilDue,  int? monthsSinceLast)  $default,) {final _that = this;
switch (_that) {
case _PlanItem():
return $default(_that.rule,_that.status,_that.lastDoneAt,_that.nextDue,_that.daysUntilDue,_that.monthsSinceLast);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CheckupRule rule,  PlanStatus status,  DateTime? lastDoneAt,  DateTime? nextDue,  int? daysUntilDue,  int? monthsSinceLast)?  $default,) {final _that = this;
switch (_that) {
case _PlanItem() when $default != null:
return $default(_that.rule,_that.status,_that.lastDoneAt,_that.nextDue,_that.daysUntilDue,_that.monthsSinceLast);case _:
  return null;

}
}

}

/// @nodoc


class _PlanItem implements PlanItem {
  const _PlanItem({required this.rule, required this.status, this.lastDoneAt, this.nextDue, this.daysUntilDue, this.monthsSinceLast});
  

@override final  CheckupRule rule;
@override final  PlanStatus status;
@override final  DateTime? lastDoneAt;
@override final  DateTime? nextDue;
/// Дней до [nextDue] (отрицательное — просрочено); `null` без визитов.
@override final  int? daysUntilDue;
/// Полных месяцев с последнего визита; `null` без визитов.
@override final  int? monthsSinceLast;

/// Create a copy of PlanItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanItemCopyWith<_PlanItem> get copyWith => __$PlanItemCopyWithImpl<_PlanItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlanItem&&(identical(other.rule, rule) || other.rule == rule)&&(identical(other.status, status) || other.status == status)&&(identical(other.lastDoneAt, lastDoneAt) || other.lastDoneAt == lastDoneAt)&&(identical(other.nextDue, nextDue) || other.nextDue == nextDue)&&(identical(other.daysUntilDue, daysUntilDue) || other.daysUntilDue == daysUntilDue)&&(identical(other.monthsSinceLast, monthsSinceLast) || other.monthsSinceLast == monthsSinceLast));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rule,status,lastDoneAt,nextDue,daysUntilDue,monthsSinceLast);
}

@override
String toString() {
    return 'PlanItem(rule: $rule, status: $status, lastDoneAt: $lastDoneAt, nextDue: $nextDue, daysUntilDue: $daysUntilDue, monthsSinceLast: $monthsSinceLast)';
}


}

/// @nodoc
abstract mixin class _$PlanItemCopyWith<$Res> implements $PlanItemCopyWith<$Res> {
  factory _$PlanItemCopyWith(_PlanItem value, $Res Function(_PlanItem) _then) = __$PlanItemCopyWithImpl;
@override @useResult
$Res call({
 CheckupRule rule, PlanStatus status, DateTime? lastDoneAt, DateTime? nextDue, int? daysUntilDue, int? monthsSinceLast
});


@override $CheckupRuleCopyWith<$Res> get rule;

}
/// @nodoc
class __$PlanItemCopyWithImpl<$Res>
    implements _$PlanItemCopyWith<$Res> {
  __$PlanItemCopyWithImpl(this._self, this._then);

  final _PlanItem _self;
  final $Res Function(_PlanItem) _then;

/// Create a copy of PlanItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rule = null,Object? status = null,Object? lastDoneAt = freezed,Object? nextDue = freezed,Object? daysUntilDue = freezed,Object? monthsSinceLast = freezed,}) {
  return _then(_PlanItem(
rule: null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as CheckupRule,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PlanStatus,lastDoneAt: freezed == lastDoneAt ? _self.lastDoneAt : lastDoneAt // ignore: cast_nullable_to_non_nullable
as DateTime?,nextDue: freezed == nextDue ? _self.nextDue : nextDue // ignore: cast_nullable_to_non_nullable
as DateTime?,daysUntilDue: freezed == daysUntilDue ? _self.daysUntilDue : daysUntilDue // ignore: cast_nullable_to_non_nullable
as int?,monthsSinceLast: freezed == monthsSinceLast ? _self.monthsSinceLast : monthsSinceLast // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of PlanItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CheckupRuleCopyWith<$Res> get rule {
  
  return $CheckupRuleCopyWith<$Res>(_self.rule, (value) {
    return _then(_self.copyWith(rule: value));
  });
}
}

/// @nodoc
mixin _$PlanOverview {

 List<PlanItem> get items;
/// Create a copy of PlanOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanOverviewCopyWith<PlanOverview> get copyWith => _$PlanOverviewCopyWithImpl<PlanOverview>(this as PlanOverview, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlanOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanOverview&&const DeepCollectionEquality().equals(other.items, _this.items));
}


@override
int get hashCode {
  final _this = this as PlanOverview;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as PlanOverview;
  return 'PlanOverview(items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $PlanOverviewCopyWith<$Res>  {
  factory $PlanOverviewCopyWith(PlanOverview value, $Res Function(PlanOverview) _then) = _$PlanOverviewCopyWithImpl;
@useResult
$Res call({
 List<PlanItem> items
});




}
/// @nodoc
class _$PlanOverviewCopyWithImpl<$Res>
    implements $PlanOverviewCopyWith<$Res> {
  _$PlanOverviewCopyWithImpl(this._self, this._then);

  final PlanOverview _self;
  final $Res Function(PlanOverview) _then;

/// Create a copy of PlanOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,}) {
  return _then(PlanOverview(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<PlanItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [PlanOverview].
extension PlanOverviewPatterns on PlanOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlanOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlanOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlanOverview value)  $default,){
final _that = this;
switch (_that) {
case _PlanOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlanOverview value)?  $default,){
final _that = this;
switch (_that) {
case _PlanOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PlanItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlanOverview() when $default != null:
return $default(_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PlanItem> items)  $default,) {final _that = this;
switch (_that) {
case _PlanOverview():
return $default(_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PlanItem> items)?  $default,) {final _that = this;
switch (_that) {
case _PlanOverview() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _PlanOverview extends PlanOverview {
  const _PlanOverview({required  List<PlanItem> items}): _items = items,super._();
  

 final  List<PlanItem> _items;
@override List<PlanItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of PlanOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanOverviewCopyWith<_PlanOverview> get copyWith => __$PlanOverviewCopyWithImpl<_PlanOverview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlanOverview&&const DeepCollectionEquality().equals(other.items, _items));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'PlanOverview(items: $items)';
}


}

/// @nodoc
abstract mixin class _$PlanOverviewCopyWith<$Res> implements $PlanOverviewCopyWith<$Res> {
  factory _$PlanOverviewCopyWith(_PlanOverview value, $Res Function(_PlanOverview) _then) = __$PlanOverviewCopyWithImpl;
@override @useResult
$Res call({
 List<PlanItem> items
});




}
/// @nodoc
class __$PlanOverviewCopyWithImpl<$Res>
    implements _$PlanOverviewCopyWith<$Res> {
  __$PlanOverviewCopyWithImpl(this._self, this._then);

  final _PlanOverview _self;
  final $Res Function(_PlanOverview) _then;

/// Create a copy of PlanOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(_PlanOverview(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<PlanItem>,
  ));
}


}

// dart format on
