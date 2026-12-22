// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visit_attachment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VisitAttachment {

 String get id;/// Исходное имя файла, показывается пользователю.
 String get fileName;/// Путь в хранилище: `<user_id>/<visit_id>/<id>.<ext>`.
 String get storagePath;
/// Create a copy of VisitAttachment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitAttachmentCopyWith<VisitAttachment> get copyWith => _$VisitAttachmentCopyWithImpl<VisitAttachment>(this as VisitAttachment, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VisitAttachment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitAttachment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.storagePath, _this.storagePath) || other.storagePath == _this.storagePath));
}


@override
int get hashCode {
  final _this = this as VisitAttachment;
  return Object.hash(runtimeType,_this.id,_this.fileName,_this.storagePath);
}

@override
String toString() {
  final _this = this as VisitAttachment;
  return 'VisitAttachment(id: ${_this.id}, fileName: ${_this.fileName}, storagePath: ${_this.storagePath})';
}


}

/// @nodoc
abstract mixin class $VisitAttachmentCopyWith<$Res>  {
  factory $VisitAttachmentCopyWith(VisitAttachment value, $Res Function(VisitAttachment) _then) = _$VisitAttachmentCopyWithImpl;
@useResult
$Res call({
 String id, String fileName, String storagePath
});




}
/// @nodoc
class _$VisitAttachmentCopyWithImpl<$Res>
    implements $VisitAttachmentCopyWith<$Res> {
  _$VisitAttachmentCopyWithImpl(this._self, this._then);

  final VisitAttachment _self;
  final $Res Function(VisitAttachment) _then;

/// Create a copy of VisitAttachment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fileName = null,Object? storagePath = null,}) {
  return _then(VisitAttachment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,storagePath: null == storagePath ? _self.storagePath : storagePath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VisitAttachment].
extension VisitAttachmentPatterns on VisitAttachment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VisitAttachment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VisitAttachment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VisitAttachment value)  $default,){
final _that = this;
switch (_that) {
case _VisitAttachment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VisitAttachment value)?  $default,){
final _that = this;
switch (_that) {
case _VisitAttachment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String fileName,  String storagePath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VisitAttachment() when $default != null:
return $default(_that.id,_that.fileName,_that.storagePath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String fileName,  String storagePath)  $default,) {final _that = this;
switch (_that) {
case _VisitAttachment():
return $default(_that.id,_that.fileName,_that.storagePath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String fileName,  String storagePath)?  $default,) {final _that = this;
switch (_that) {
case _VisitAttachment() when $default != null:
return $default(_that.id,_that.fileName,_that.storagePath);case _:
  return null;

}
}

}

/// @nodoc


class _VisitAttachment implements VisitAttachment {
  const _VisitAttachment({required this.id, required this.fileName, required this.storagePath});
  

@override final  String id;
/// Исходное имя файла, показывается пользователю.
@override final  String fileName;
/// Путь в хранилище: `<user_id>/<visit_id>/<id>.<ext>`.
@override final  String storagePath;

/// Create a copy of VisitAttachment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisitAttachmentCopyWith<_VisitAttachment> get copyWith => __$VisitAttachmentCopyWithImpl<_VisitAttachment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisitAttachment&&(identical(other.id, id) || other.id == id)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.storagePath, storagePath) || other.storagePath == storagePath));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,fileName,storagePath);
}

@override
String toString() {
    return 'VisitAttachment(id: $id, fileName: $fileName, storagePath: $storagePath)';
}


}

/// @nodoc
abstract mixin class _$VisitAttachmentCopyWith<$Res> implements $VisitAttachmentCopyWith<$Res> {
  factory _$VisitAttachmentCopyWith(_VisitAttachment value, $Res Function(_VisitAttachment) _then) = __$VisitAttachmentCopyWithImpl;
@override @useResult
$Res call({
 String id, String fileName, String storagePath
});




}
/// @nodoc
class __$VisitAttachmentCopyWithImpl<$Res>
    implements _$VisitAttachmentCopyWith<$Res> {
  __$VisitAttachmentCopyWithImpl(this._self, this._then);

  final _VisitAttachment _self;
  final $Res Function(_VisitAttachment) _then;

/// Create a copy of VisitAttachment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fileName = null,Object? storagePath = null,}) {
  return _then(_VisitAttachment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,storagePath: null == storagePath ? _self.storagePath : storagePath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
