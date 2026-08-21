// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'aim.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Aim {

/// Radians, measured from the +x axis, in table space.
 double get angle;/// 0..1, scaled to the maximum cue speed by the server.
 double get power;/// Contact point on the cue ball's face in units of the radius: x is side
/// spin, y is follow when positive and draw when negative. Clamped to the
/// miscue limit by the server, and to the same limit here so the puck
/// cannot be dragged somewhere the shot will not honour.
 Offset get spin;
/// Create a copy of Aim
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AimCopyWith<Aim> get copyWith => _$AimCopyWithImpl<Aim>(this as Aim, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Aim&&(identical(other.angle, angle) || other.angle == angle)&&(identical(other.power, power) || other.power == power)&&(identical(other.spin, spin) || other.spin == spin));
}


@override
int get hashCode => Object.hash(runtimeType,angle,power,spin);

@override
String toString() {
  return 'Aim(angle: $angle, power: $power, spin: $spin)';
}


}

/// @nodoc
abstract mixin class $AimCopyWith<$Res>  {
  factory $AimCopyWith(Aim value, $Res Function(Aim) _then) = _$AimCopyWithImpl;
@useResult
$Res call({
 double angle, double power, Offset spin
});




}
/// @nodoc
class _$AimCopyWithImpl<$Res>
    implements $AimCopyWith<$Res> {
  _$AimCopyWithImpl(this._self, this._then);

  final Aim _self;
  final $Res Function(Aim) _then;

/// Create a copy of Aim
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? angle = null,Object? power = null,Object? spin = null,}) {
  return _then(_self.copyWith(
angle: null == angle ? _self.angle : angle // ignore: cast_nullable_to_non_nullable
as double,power: null == power ? _self.power : power // ignore: cast_nullable_to_non_nullable
as double,spin: null == spin ? _self.spin : spin // ignore: cast_nullable_to_non_nullable
as Offset,
  ));
}

}


/// Adds pattern-matching-related methods to [Aim].
extension AimPatterns on Aim {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Aim value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Aim() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Aim value)  $default,){
final _that = this;
switch (_that) {
case _Aim():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Aim value)?  $default,){
final _that = this;
switch (_that) {
case _Aim() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double angle,  double power,  Offset spin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Aim() when $default != null:
return $default(_that.angle,_that.power,_that.spin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double angle,  double power,  Offset spin)  $default,) {final _that = this;
switch (_that) {
case _Aim():
return $default(_that.angle,_that.power,_that.spin);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double angle,  double power,  Offset spin)?  $default,) {final _that = this;
switch (_that) {
case _Aim() when $default != null:
return $default(_that.angle,_that.power,_that.spin);case _:
  return null;

}
}

}

/// @nodoc


class _Aim extends Aim {
  const _Aim({this.angle = math.pi / 2, this.power = 0.55, this.spin = Offset.zero}): super._();
  

/// Radians, measured from the +x axis, in table space.
@override@JsonKey() final  double angle;
/// 0..1, scaled to the maximum cue speed by the server.
@override@JsonKey() final  double power;
/// Contact point on the cue ball's face in units of the radius: x is side
/// spin, y is follow when positive and draw when negative. Clamped to the
/// miscue limit by the server, and to the same limit here so the puck
/// cannot be dragged somewhere the shot will not honour.
@override@JsonKey() final  Offset spin;

/// Create a copy of Aim
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AimCopyWith<_Aim> get copyWith => __$AimCopyWithImpl<_Aim>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Aim&&(identical(other.angle, angle) || other.angle == angle)&&(identical(other.power, power) || other.power == power)&&(identical(other.spin, spin) || other.spin == spin));
}


@override
int get hashCode => Object.hash(runtimeType,angle,power,spin);

@override
String toString() {
  return 'Aim(angle: $angle, power: $power, spin: $spin)';
}


}

/// @nodoc
abstract mixin class _$AimCopyWith<$Res> implements $AimCopyWith<$Res> {
  factory _$AimCopyWith(_Aim value, $Res Function(_Aim) _then) = __$AimCopyWithImpl;
@override @useResult
$Res call({
 double angle, double power, Offset spin
});




}
/// @nodoc
class __$AimCopyWithImpl<$Res>
    implements _$AimCopyWith<$Res> {
  __$AimCopyWithImpl(this._self, this._then);

  final _Aim _self;
  final $Res Function(_Aim) _then;

/// Create a copy of Aim
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? angle = null,Object? power = null,Object? spin = null,}) {
  return _then(_Aim(
angle: null == angle ? _self.angle : angle // ignore: cast_nullable_to_non_nullable
as double,power: null == power ? _self.power : power // ignore: cast_nullable_to_non_nullable
as double,spin: null == spin ? _self.spin : spin // ignore: cast_nullable_to_non_nullable
as Offset,
  ));
}


}

/// @nodoc
mixin _$AimPreview {

/// Where the cue ball's centre is at the moment of contact.
 Offset get contact;/// The ball that would be struck, if any; null when the cue ball reaches
/// a cushion first.
 int? get target;/// Unit vector along which the struck ball departs, along the line of
/// centres. Null when nothing is struck.
 Offset? get objectDirection;
/// Create a copy of AimPreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AimPreviewCopyWith<AimPreview> get copyWith => _$AimPreviewCopyWithImpl<AimPreview>(this as AimPreview, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AimPreview&&(identical(other.contact, contact) || other.contact == contact)&&(identical(other.target, target) || other.target == target)&&(identical(other.objectDirection, objectDirection) || other.objectDirection == objectDirection));
}


@override
int get hashCode => Object.hash(runtimeType,contact,target,objectDirection);

@override
String toString() {
  return 'AimPreview(contact: $contact, target: $target, objectDirection: $objectDirection)';
}


}

/// @nodoc
abstract mixin class $AimPreviewCopyWith<$Res>  {
  factory $AimPreviewCopyWith(AimPreview value, $Res Function(AimPreview) _then) = _$AimPreviewCopyWithImpl;
@useResult
$Res call({
 Offset contact, int? target, Offset? objectDirection
});




}
/// @nodoc
class _$AimPreviewCopyWithImpl<$Res>
    implements $AimPreviewCopyWith<$Res> {
  _$AimPreviewCopyWithImpl(this._self, this._then);

  final AimPreview _self;
  final $Res Function(AimPreview) _then;

/// Create a copy of AimPreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contact = null,Object? target = freezed,Object? objectDirection = freezed,}) {
  return _then(_self.copyWith(
contact: null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as Offset,target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as int?,objectDirection: freezed == objectDirection ? _self.objectDirection : objectDirection // ignore: cast_nullable_to_non_nullable
as Offset?,
  ));
}

}


/// Adds pattern-matching-related methods to [AimPreview].
extension AimPreviewPatterns on AimPreview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AimPreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AimPreview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AimPreview value)  $default,){
final _that = this;
switch (_that) {
case _AimPreview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AimPreview value)?  $default,){
final _that = this;
switch (_that) {
case _AimPreview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Offset contact,  int? target,  Offset? objectDirection)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AimPreview() when $default != null:
return $default(_that.contact,_that.target,_that.objectDirection);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Offset contact,  int? target,  Offset? objectDirection)  $default,) {final _that = this;
switch (_that) {
case _AimPreview():
return $default(_that.contact,_that.target,_that.objectDirection);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Offset contact,  int? target,  Offset? objectDirection)?  $default,) {final _that = this;
switch (_that) {
case _AimPreview() when $default != null:
return $default(_that.contact,_that.target,_that.objectDirection);case _:
  return null;

}
}

}

/// @nodoc


class _AimPreview implements AimPreview {
  const _AimPreview({required this.contact, required this.target, required this.objectDirection});
  

/// Where the cue ball's centre is at the moment of contact.
@override final  Offset contact;
/// The ball that would be struck, if any; null when the cue ball reaches
/// a cushion first.
@override final  int? target;
/// Unit vector along which the struck ball departs, along the line of
/// centres. Null when nothing is struck.
@override final  Offset? objectDirection;

/// Create a copy of AimPreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AimPreviewCopyWith<_AimPreview> get copyWith => __$AimPreviewCopyWithImpl<_AimPreview>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AimPreview&&(identical(other.contact, contact) || other.contact == contact)&&(identical(other.target, target) || other.target == target)&&(identical(other.objectDirection, objectDirection) || other.objectDirection == objectDirection));
}


@override
int get hashCode => Object.hash(runtimeType,contact,target,objectDirection);

@override
String toString() {
  return 'AimPreview(contact: $contact, target: $target, objectDirection: $objectDirection)';
}


}

/// @nodoc
abstract mixin class _$AimPreviewCopyWith<$Res> implements $AimPreviewCopyWith<$Res> {
  factory _$AimPreviewCopyWith(_AimPreview value, $Res Function(_AimPreview) _then) = __$AimPreviewCopyWithImpl;
@override @useResult
$Res call({
 Offset contact, int? target, Offset? objectDirection
});




}
/// @nodoc
class __$AimPreviewCopyWithImpl<$Res>
    implements _$AimPreviewCopyWith<$Res> {
  __$AimPreviewCopyWithImpl(this._self, this._then);

  final _AimPreview _self;
  final $Res Function(_AimPreview) _then;

/// Create a copy of AimPreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contact = null,Object? target = freezed,Object? objectDirection = freezed,}) {
  return _then(_AimPreview(
contact: null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as Offset,target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as int?,objectDirection: freezed == objectDirection ? _self.objectDirection : objectDirection // ignore: cast_nullable_to_non_nullable
as Offset?,
  ));
}


}

/// @nodoc
mixin _$AimSample {

 int get atMs; double get angle;
/// Create a copy of AimSample
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AimSampleCopyWith<AimSample> get copyWith => _$AimSampleCopyWithImpl<AimSample>(this as AimSample, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AimSample&&(identical(other.atMs, atMs) || other.atMs == atMs)&&(identical(other.angle, angle) || other.angle == angle));
}


@override
int get hashCode => Object.hash(runtimeType,atMs,angle);

@override
String toString() {
  return 'AimSample(atMs: $atMs, angle: $angle)';
}


}

/// @nodoc
abstract mixin class $AimSampleCopyWith<$Res>  {
  factory $AimSampleCopyWith(AimSample value, $Res Function(AimSample) _then) = _$AimSampleCopyWithImpl;
@useResult
$Res call({
 int atMs, double angle
});




}
/// @nodoc
class _$AimSampleCopyWithImpl<$Res>
    implements $AimSampleCopyWith<$Res> {
  _$AimSampleCopyWithImpl(this._self, this._then);

  final AimSample _self;
  final $Res Function(AimSample) _then;

/// Create a copy of AimSample
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? atMs = null,Object? angle = null,}) {
  return _then(_self.copyWith(
atMs: null == atMs ? _self.atMs : atMs // ignore: cast_nullable_to_non_nullable
as int,angle: null == angle ? _self.angle : angle // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [AimSample].
extension AimSamplePatterns on AimSample {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AimSample value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AimSample() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AimSample value)  $default,){
final _that = this;
switch (_that) {
case _AimSample():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AimSample value)?  $default,){
final _that = this;
switch (_that) {
case _AimSample() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int atMs,  double angle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AimSample() when $default != null:
return $default(_that.atMs,_that.angle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int atMs,  double angle)  $default,) {final _that = this;
switch (_that) {
case _AimSample():
return $default(_that.atMs,_that.angle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int atMs,  double angle)?  $default,) {final _that = this;
switch (_that) {
case _AimSample() when $default != null:
return $default(_that.atMs,_that.angle);case _:
  return null;

}
}

}

/// @nodoc


class _AimSample implements AimSample {
  const _AimSample({required this.atMs, required this.angle});
  

@override final  int atMs;
@override final  double angle;

/// Create a copy of AimSample
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AimSampleCopyWith<_AimSample> get copyWith => __$AimSampleCopyWithImpl<_AimSample>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AimSample&&(identical(other.atMs, atMs) || other.atMs == atMs)&&(identical(other.angle, angle) || other.angle == angle));
}


@override
int get hashCode => Object.hash(runtimeType,atMs,angle);

@override
String toString() {
  return 'AimSample(atMs: $atMs, angle: $angle)';
}


}

/// @nodoc
abstract mixin class _$AimSampleCopyWith<$Res> implements $AimSampleCopyWith<$Res> {
  factory _$AimSampleCopyWith(_AimSample value, $Res Function(_AimSample) _then) = __$AimSampleCopyWithImpl;
@override @useResult
$Res call({
 int atMs, double angle
});




}
/// @nodoc
class __$AimSampleCopyWithImpl<$Res>
    implements _$AimSampleCopyWith<$Res> {
  __$AimSampleCopyWithImpl(this._self, this._then);

  final _AimSample _self;
  final $Res Function(_AimSample) _then;

/// Create a copy of AimSample
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? atMs = null,Object? angle = null,}) {
  return _then(_AimSample(
atMs: null == atMs ? _self.atMs : atMs // ignore: cast_nullable_to_non_nullable
as int,angle: null == angle ? _self.angle : angle // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
