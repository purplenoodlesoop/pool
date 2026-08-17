// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'table_geometry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TableProjection {

/// Screen position of the table's (0, 0) corner.
 Offset get origin;/// Pixels per metre.
 double get scale;
/// Create a copy of TableProjection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TableProjectionCopyWith<TableProjection> get copyWith => _$TableProjectionCopyWithImpl<TableProjection>(this as TableProjection, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TableProjection&&(identical(other.origin, origin) || other.origin == origin)&&(identical(other.scale, scale) || other.scale == scale));
}


@override
int get hashCode => Object.hash(runtimeType,origin,scale);

@override
String toString() {
  return 'TableProjection(origin: $origin, scale: $scale)';
}


}

/// @nodoc
abstract mixin class $TableProjectionCopyWith<$Res>  {
  factory $TableProjectionCopyWith(TableProjection value, $Res Function(TableProjection) _then) = _$TableProjectionCopyWithImpl;
@useResult
$Res call({
 Offset origin, double scale
});




}
/// @nodoc
class _$TableProjectionCopyWithImpl<$Res>
    implements $TableProjectionCopyWith<$Res> {
  _$TableProjectionCopyWithImpl(this._self, this._then);

  final TableProjection _self;
  final $Res Function(TableProjection) _then;

/// Create a copy of TableProjection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? origin = null,Object? scale = null,}) {
  return _then(_self.copyWith(
origin: null == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as Offset,scale: null == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [TableProjection].
extension TableProjectionPatterns on TableProjection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TableProjection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TableProjection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TableProjection value)  $default,){
final _that = this;
switch (_that) {
case _TableProjection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TableProjection value)?  $default,){
final _that = this;
switch (_that) {
case _TableProjection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Offset origin,  double scale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TableProjection() when $default != null:
return $default(_that.origin,_that.scale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Offset origin,  double scale)  $default,) {final _that = this;
switch (_that) {
case _TableProjection():
return $default(_that.origin,_that.scale);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Offset origin,  double scale)?  $default,) {final _that = this;
switch (_that) {
case _TableProjection() when $default != null:
return $default(_that.origin,_that.scale);case _:
  return null;

}
}

}

/// @nodoc


class _TableProjection extends TableProjection {
  const _TableProjection({required this.origin, required this.scale}): super._();
  

/// Screen position of the table's (0, 0) corner.
@override final  Offset origin;
/// Pixels per metre.
@override final  double scale;

/// Create a copy of TableProjection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TableProjectionCopyWith<_TableProjection> get copyWith => __$TableProjectionCopyWithImpl<_TableProjection>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TableProjection&&(identical(other.origin, origin) || other.origin == origin)&&(identical(other.scale, scale) || other.scale == scale));
}


@override
int get hashCode => Object.hash(runtimeType,origin,scale);

@override
String toString() {
  return 'TableProjection(origin: $origin, scale: $scale)';
}


}

/// @nodoc
abstract mixin class _$TableProjectionCopyWith<$Res> implements $TableProjectionCopyWith<$Res> {
  factory _$TableProjectionCopyWith(_TableProjection value, $Res Function(_TableProjection) _then) = __$TableProjectionCopyWithImpl;
@override @useResult
$Res call({
 Offset origin, double scale
});




}
/// @nodoc
class __$TableProjectionCopyWithImpl<$Res>
    implements _$TableProjectionCopyWith<$Res> {
  __$TableProjectionCopyWithImpl(this._self, this._then);

  final _TableProjection _self;
  final $Res Function(_TableProjection) _then;

/// Create a copy of TableProjection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? origin = null,Object? scale = null,}) {
  return _then(_TableProjection(
origin: null == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as Offset,scale: null == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
