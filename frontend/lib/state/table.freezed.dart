// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'table.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Touch {

 int get pointer; Offset get at;
/// Create a copy of Touch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TouchCopyWith<Touch> get copyWith => _$TouchCopyWithImpl<Touch>(this as Touch, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Touch&&(identical(other.pointer, pointer) || other.pointer == pointer)&&(identical(other.at, at) || other.at == at));
}


@override
int get hashCode => Object.hash(runtimeType,pointer,at);

@override
String toString() {
  return 'Touch(pointer: $pointer, at: $at)';
}


}

/// @nodoc
abstract mixin class $TouchCopyWith<$Res>  {
  factory $TouchCopyWith(Touch value, $Res Function(Touch) _then) = _$TouchCopyWithImpl;
@useResult
$Res call({
 int pointer, Offset at
});




}
/// @nodoc
class _$TouchCopyWithImpl<$Res>
    implements $TouchCopyWith<$Res> {
  _$TouchCopyWithImpl(this._self, this._then);

  final Touch _self;
  final $Res Function(Touch) _then;

/// Create a copy of Touch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pointer = null,Object? at = null,}) {
  return _then(_self.copyWith(
pointer: null == pointer ? _self.pointer : pointer // ignore: cast_nullable_to_non_nullable
as int,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as Offset,
  ));
}

}


/// Adds pattern-matching-related methods to [Touch].
extension TouchPatterns on Touch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Touch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Touch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Touch value)  $default,){
final _that = this;
switch (_that) {
case _Touch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Touch value)?  $default,){
final _that = this;
switch (_that) {
case _Touch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pointer,  Offset at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Touch() when $default != null:
return $default(_that.pointer,_that.at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pointer,  Offset at)  $default,) {final _that = this;
switch (_that) {
case _Touch():
return $default(_that.pointer,_that.at);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pointer,  Offset at)?  $default,) {final _that = this;
switch (_that) {
case _Touch() when $default != null:
return $default(_that.pointer,_that.at);case _:
  return null;

}
}

}

/// @nodoc


class _Touch implements Touch {
  const _Touch({required this.pointer, required this.at});
  

@override final  int pointer;
@override final  Offset at;

/// Create a copy of Touch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TouchCopyWith<_Touch> get copyWith => __$TouchCopyWithImpl<_Touch>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Touch&&(identical(other.pointer, pointer) || other.pointer == pointer)&&(identical(other.at, at) || other.at == at));
}


@override
int get hashCode => Object.hash(runtimeType,pointer,at);

@override
String toString() {
  return 'Touch(pointer: $pointer, at: $at)';
}


}

/// @nodoc
abstract mixin class _$TouchCopyWith<$Res> implements $TouchCopyWith<$Res> {
  factory _$TouchCopyWith(_Touch value, $Res Function(_Touch) _then) = __$TouchCopyWithImpl;
@override @useResult
$Res call({
 int pointer, Offset at
});




}
/// @nodoc
class __$TouchCopyWithImpl<$Res>
    implements _$TouchCopyWith<$Res> {
  __$TouchCopyWithImpl(this._self, this._then);

  final _Touch _self;
  final $Res Function(_Touch) _then;

/// Create a copy of Touch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pointer = null,Object? at = null,}) {
  return _then(_Touch(
pointer: null == pointer ? _self.pointer : pointer // ignore: cast_nullable_to_non_nullable
as int,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as Offset,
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

/// @nodoc
mixin _$Grip {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Grip);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Grip()';
}


}

/// @nodoc
class $GripCopyWith<$Res>  {
$GripCopyWith(Grip _, $Res Function(Grip) __);
}


/// Adds pattern-matching-related methods to [Grip].
extension GripPatterns on Grip {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NoGrip value)?  none,TResult Function( CarryingBall value)?  ball,TResult Function( Swinging value)?  swing,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NoGrip() when none != null:
return none(_that);case CarryingBall() when ball != null:
return ball(_that);case Swinging() when swing != null:
return swing(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NoGrip value)  none,required TResult Function( CarryingBall value)  ball,required TResult Function( Swinging value)  swing,}){
final _that = this;
switch (_that) {
case NoGrip():
return none(_that);case CarryingBall():
return ball(_that);case Swinging():
return swing(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NoGrip value)?  none,TResult? Function( CarryingBall value)?  ball,TResult? Function( Swinging value)?  swing,}){
final _that = this;
switch (_that) {
case NoGrip() when none != null:
return none(_that);case CarryingBall() when ball != null:
return ball(_that);case Swinging() when swing != null:
return swing(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  none,TResult Function( int pointer)?  ball,TResult Function( int pointer,  Offset from,  int sinceMs,  Offset last,  double travelled,  List<AimSample> trail)?  swing,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NoGrip() when none != null:
return none();case CarryingBall() when ball != null:
return ball(_that.pointer);case Swinging() when swing != null:
return swing(_that.pointer,_that.from,_that.sinceMs,_that.last,_that.travelled,_that.trail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  none,required TResult Function( int pointer)  ball,required TResult Function( int pointer,  Offset from,  int sinceMs,  Offset last,  double travelled,  List<AimSample> trail)  swing,}) {final _that = this;
switch (_that) {
case NoGrip():
return none();case CarryingBall():
return ball(_that.pointer);case Swinging():
return swing(_that.pointer,_that.from,_that.sinceMs,_that.last,_that.travelled,_that.trail);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  none,TResult? Function( int pointer)?  ball,TResult? Function( int pointer,  Offset from,  int sinceMs,  Offset last,  double travelled,  List<AimSample> trail)?  swing,}) {final _that = this;
switch (_that) {
case NoGrip() when none != null:
return none();case CarryingBall() when ball != null:
return ball(_that.pointer);case Swinging() when swing != null:
return swing(_that.pointer,_that.from,_that.sinceMs,_that.last,_that.travelled,_that.trail);case _:
  return null;

}
}

}

/// @nodoc


class NoGrip implements Grip {
  const NoGrip();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoGrip);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Grip.none()';
}


}




/// @nodoc


class CarryingBall implements Grip {
  const CarryingBall({required this.pointer});
  

 final  int pointer;

/// Create a copy of Grip
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CarryingBallCopyWith<CarryingBall> get copyWith => _$CarryingBallCopyWithImpl<CarryingBall>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CarryingBall&&(identical(other.pointer, pointer) || other.pointer == pointer));
}


@override
int get hashCode => Object.hash(runtimeType,pointer);

@override
String toString() {
  return 'Grip.ball(pointer: $pointer)';
}


}

/// @nodoc
abstract mixin class $CarryingBallCopyWith<$Res> implements $GripCopyWith<$Res> {
  factory $CarryingBallCopyWith(CarryingBall value, $Res Function(CarryingBall) _then) = _$CarryingBallCopyWithImpl;
@useResult
$Res call({
 int pointer
});




}
/// @nodoc
class _$CarryingBallCopyWithImpl<$Res>
    implements $CarryingBallCopyWith<$Res> {
  _$CarryingBallCopyWithImpl(this._self, this._then);

  final CarryingBall _self;
  final $Res Function(CarryingBall) _then;

/// Create a copy of Grip
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pointer = null,}) {
  return _then(CarryingBall(
pointer: null == pointer ? _self.pointer : pointer // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class Swinging implements Grip {
  const Swinging({required this.pointer, required this.from, required this.sinceMs, required this.last, required this.travelled, required final  List<AimSample> trail}): _trail = trail;
  

 final  int pointer;
 final  Offset from;
 final  int sinceMs;
 final  Offset last;
 final  double travelled;
 final  List<AimSample> _trail;
 List<AimSample> get trail {
  if (_trail is EqualUnmodifiableListView) return _trail;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trail);
}


/// Create a copy of Grip
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SwingingCopyWith<Swinging> get copyWith => _$SwingingCopyWithImpl<Swinging>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Swinging&&(identical(other.pointer, pointer) || other.pointer == pointer)&&(identical(other.from, from) || other.from == from)&&(identical(other.sinceMs, sinceMs) || other.sinceMs == sinceMs)&&(identical(other.last, last) || other.last == last)&&(identical(other.travelled, travelled) || other.travelled == travelled)&&const DeepCollectionEquality().equals(other._trail, _trail));
}


@override
int get hashCode => Object.hash(runtimeType,pointer,from,sinceMs,last,travelled,const DeepCollectionEquality().hash(_trail));

@override
String toString() {
  return 'Grip.swing(pointer: $pointer, from: $from, sinceMs: $sinceMs, last: $last, travelled: $travelled, trail: $trail)';
}


}

/// @nodoc
abstract mixin class $SwingingCopyWith<$Res> implements $GripCopyWith<$Res> {
  factory $SwingingCopyWith(Swinging value, $Res Function(Swinging) _then) = _$SwingingCopyWithImpl;
@useResult
$Res call({
 int pointer, Offset from, int sinceMs, Offset last, double travelled, List<AimSample> trail
});




}
/// @nodoc
class _$SwingingCopyWithImpl<$Res>
    implements $SwingingCopyWith<$Res> {
  _$SwingingCopyWithImpl(this._self, this._then);

  final Swinging _self;
  final $Res Function(Swinging) _then;

/// Create a copy of Grip
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pointer = null,Object? from = null,Object? sinceMs = null,Object? last = null,Object? travelled = null,Object? trail = null,}) {
  return _then(Swinging(
pointer: null == pointer ? _self.pointer : pointer // ignore: cast_nullable_to_non_nullable
as int,from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as Offset,sinceMs: null == sinceMs ? _self.sinceMs : sinceMs // ignore: cast_nullable_to_non_nullable
as int,last: null == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as Offset,travelled: null == travelled ? _self.travelled : travelled // ignore: cast_nullable_to_non_nullable
as double,trail: null == trail ? _self._trail : trail // ignore: cast_nullable_to_non_nullable
as List<AimSample>,
  ));
}


}

/// @nodoc
mixin _$Cue {

 Aim get aim;/// Whether this shot has been lined up, which is what puts the cue and
/// the aiming line on the felt.
 bool get aiming;/// Where the cue ball is being put, while the player has it in hand.
 Offset? get placing;/// What the player's finger is doing, if anything.
///
/// Having ball in hand must not cost you the ability to aim, which is
/// what happens if every drag repositions the ball. Grabbing the cue ball
/// moves it; dragging anywhere else lines the shot up — the same split a
/// player makes with their hand on a real table.
 Grip get grip;/// The pocket named for the eight, which is the only called shot.
 int? get called;
/// Create a copy of Cue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CueCopyWith<Cue> get copyWith => _$CueCopyWithImpl<Cue>(this as Cue, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Cue&&(identical(other.aim, aim) || other.aim == aim)&&(identical(other.aiming, aiming) || other.aiming == aiming)&&(identical(other.placing, placing) || other.placing == placing)&&(identical(other.grip, grip) || other.grip == grip)&&(identical(other.called, called) || other.called == called));
}


@override
int get hashCode => Object.hash(runtimeType,aim,aiming,placing,grip,called);

@override
String toString() {
  return 'Cue(aim: $aim, aiming: $aiming, placing: $placing, grip: $grip, called: $called)';
}


}

/// @nodoc
abstract mixin class $CueCopyWith<$Res>  {
  factory $CueCopyWith(Cue value, $Res Function(Cue) _then) = _$CueCopyWithImpl;
@useResult
$Res call({
 Aim aim, bool aiming, Offset? placing, Grip grip, int? called
});


$AimCopyWith<$Res> get aim;$GripCopyWith<$Res> get grip;

}
/// @nodoc
class _$CueCopyWithImpl<$Res>
    implements $CueCopyWith<$Res> {
  _$CueCopyWithImpl(this._self, this._then);

  final Cue _self;
  final $Res Function(Cue) _then;

/// Create a copy of Cue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? aim = null,Object? aiming = null,Object? placing = freezed,Object? grip = null,Object? called = freezed,}) {
  return _then(_self.copyWith(
aim: null == aim ? _self.aim : aim // ignore: cast_nullable_to_non_nullable
as Aim,aiming: null == aiming ? _self.aiming : aiming // ignore: cast_nullable_to_non_nullable
as bool,placing: freezed == placing ? _self.placing : placing // ignore: cast_nullable_to_non_nullable
as Offset?,grip: null == grip ? _self.grip : grip // ignore: cast_nullable_to_non_nullable
as Grip,called: freezed == called ? _self.called : called // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of Cue
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AimCopyWith<$Res> get aim {
  
  return $AimCopyWith<$Res>(_self.aim, (value) {
    return _then(_self.copyWith(aim: value));
  });
}/// Create a copy of Cue
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GripCopyWith<$Res> get grip {
  
  return $GripCopyWith<$Res>(_self.grip, (value) {
    return _then(_self.copyWith(grip: value));
  });
}
}


/// Adds pattern-matching-related methods to [Cue].
extension CuePatterns on Cue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Cue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Cue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Cue value)  $default,){
final _that = this;
switch (_that) {
case _Cue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Cue value)?  $default,){
final _that = this;
switch (_that) {
case _Cue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Aim aim,  bool aiming,  Offset? placing,  Grip grip,  int? called)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Cue() when $default != null:
return $default(_that.aim,_that.aiming,_that.placing,_that.grip,_that.called);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Aim aim,  bool aiming,  Offset? placing,  Grip grip,  int? called)  $default,) {final _that = this;
switch (_that) {
case _Cue():
return $default(_that.aim,_that.aiming,_that.placing,_that.grip,_that.called);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Aim aim,  bool aiming,  Offset? placing,  Grip grip,  int? called)?  $default,) {final _that = this;
switch (_that) {
case _Cue() when $default != null:
return $default(_that.aim,_that.aiming,_that.placing,_that.grip,_that.called);case _:
  return null;

}
}

}

/// @nodoc


class _Cue extends Cue {
  const _Cue({required this.aim, required this.aiming, required this.placing, required this.grip, required this.called}): super._();
  

@override final  Aim aim;
/// Whether this shot has been lined up, which is what puts the cue and
/// the aiming line on the felt.
@override final  bool aiming;
/// Where the cue ball is being put, while the player has it in hand.
@override final  Offset? placing;
/// What the player's finger is doing, if anything.
///
/// Having ball in hand must not cost you the ability to aim, which is
/// what happens if every drag repositions the ball. Grabbing the cue ball
/// moves it; dragging anywhere else lines the shot up — the same split a
/// player makes with their hand on a real table.
@override final  Grip grip;
/// The pocket named for the eight, which is the only called shot.
@override final  int? called;

/// Create a copy of Cue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CueCopyWith<_Cue> get copyWith => __$CueCopyWithImpl<_Cue>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Cue&&(identical(other.aim, aim) || other.aim == aim)&&(identical(other.aiming, aiming) || other.aiming == aiming)&&(identical(other.placing, placing) || other.placing == placing)&&(identical(other.grip, grip) || other.grip == grip)&&(identical(other.called, called) || other.called == called));
}


@override
int get hashCode => Object.hash(runtimeType,aim,aiming,placing,grip,called);

@override
String toString() {
  return 'Cue(aim: $aim, aiming: $aiming, placing: $placing, grip: $grip, called: $called)';
}


}

/// @nodoc
abstract mixin class _$CueCopyWith<$Res> implements $CueCopyWith<$Res> {
  factory _$CueCopyWith(_Cue value, $Res Function(_Cue) _then) = __$CueCopyWithImpl;
@override @useResult
$Res call({
 Aim aim, bool aiming, Offset? placing, Grip grip, int? called
});


@override $AimCopyWith<$Res> get aim;@override $GripCopyWith<$Res> get grip;

}
/// @nodoc
class __$CueCopyWithImpl<$Res>
    implements _$CueCopyWith<$Res> {
  __$CueCopyWithImpl(this._self, this._then);

  final _Cue _self;
  final $Res Function(_Cue) _then;

/// Create a copy of Cue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? aim = null,Object? aiming = null,Object? placing = freezed,Object? grip = null,Object? called = freezed,}) {
  return _then(_Cue(
aim: null == aim ? _self.aim : aim // ignore: cast_nullable_to_non_nullable
as Aim,aiming: null == aiming ? _self.aiming : aiming // ignore: cast_nullable_to_non_nullable
as bool,placing: freezed == placing ? _self.placing : placing // ignore: cast_nullable_to_non_nullable
as Offset?,grip: null == grip ? _self.grip : grip // ignore: cast_nullable_to_non_nullable
as Grip,called: freezed == called ? _self.called : called // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of Cue
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AimCopyWith<$Res> get aim {
  
  return $AimCopyWith<$Res>(_self.aim, (value) {
    return _then(_self.copyWith(aim: value));
  });
}/// Create a copy of Cue
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GripCopyWith<$Res> get grip {
  
  return $GripCopyWith<$Res>(_self.grip, (value) {
    return _then(_self.copyWith(grip: value));
  });
}
}

/// @nodoc
mixin _$Shot {

/// A shot is with the server.
 bool get sending;/// The table as it stood when the shot now rolling was struck.
///
/// A shot arrives with the state it produced, and that state is taken at
/// once — the lobby needs it whether or not a table is open. Holding the
/// previous one here is what stops the screen announcing the result over
/// the top of the animation: an opponent would otherwise read "your shot"
/// while the pack was still spreading.
 pb.MatchView? get frozen;
/// Create a copy of Shot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShotCopyWith<Shot> get copyWith => _$ShotCopyWithImpl<Shot>(this as Shot, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Shot&&(identical(other.sending, sending) || other.sending == sending)&&(identical(other.frozen, frozen) || other.frozen == frozen));
}


@override
int get hashCode => Object.hash(runtimeType,sending,frozen);

@override
String toString() {
  return 'Shot(sending: $sending, frozen: $frozen)';
}


}

/// @nodoc
abstract mixin class $ShotCopyWith<$Res>  {
  factory $ShotCopyWith(Shot value, $Res Function(Shot) _then) = _$ShotCopyWithImpl;
@useResult
$Res call({
 bool sending, pb.MatchView? frozen
});




}
/// @nodoc
class _$ShotCopyWithImpl<$Res>
    implements $ShotCopyWith<$Res> {
  _$ShotCopyWithImpl(this._self, this._then);

  final Shot _self;
  final $Res Function(Shot) _then;

/// Create a copy of Shot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sending = null,Object? frozen = freezed,}) {
  return _then(_self.copyWith(
sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,frozen: freezed == frozen ? _self.frozen : frozen // ignore: cast_nullable_to_non_nullable
as pb.MatchView?,
  ));
}

}


/// Adds pattern-matching-related methods to [Shot].
extension ShotPatterns on Shot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Shot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Shot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Shot value)  $default,){
final _that = this;
switch (_that) {
case _Shot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Shot value)?  $default,){
final _that = this;
switch (_that) {
case _Shot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool sending,  pb.MatchView? frozen)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Shot() when $default != null:
return $default(_that.sending,_that.frozen);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool sending,  pb.MatchView? frozen)  $default,) {final _that = this;
switch (_that) {
case _Shot():
return $default(_that.sending,_that.frozen);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool sending,  pb.MatchView? frozen)?  $default,) {final _that = this;
switch (_that) {
case _Shot() when $default != null:
return $default(_that.sending,_that.frozen);case _:
  return null;

}
}

}

/// @nodoc


class _Shot extends Shot {
  const _Shot({required this.sending, required this.frozen}): super._();
  

/// A shot is with the server.
@override final  bool sending;
/// The table as it stood when the shot now rolling was struck.
///
/// A shot arrives with the state it produced, and that state is taken at
/// once — the lobby needs it whether or not a table is open. Holding the
/// previous one here is what stops the screen announcing the result over
/// the top of the animation: an opponent would otherwise read "your shot"
/// while the pack was still spreading.
@override final  pb.MatchView? frozen;

/// Create a copy of Shot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShotCopyWith<_Shot> get copyWith => __$ShotCopyWithImpl<_Shot>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Shot&&(identical(other.sending, sending) || other.sending == sending)&&(identical(other.frozen, frozen) || other.frozen == frozen));
}


@override
int get hashCode => Object.hash(runtimeType,sending,frozen);

@override
String toString() {
  return 'Shot(sending: $sending, frozen: $frozen)';
}


}

/// @nodoc
abstract mixin class _$ShotCopyWith<$Res> implements $ShotCopyWith<$Res> {
  factory _$ShotCopyWith(_Shot value, $Res Function(_Shot) _then) = __$ShotCopyWithImpl;
@override @useResult
$Res call({
 bool sending, pb.MatchView? frozen
});




}
/// @nodoc
class __$ShotCopyWithImpl<$Res>
    implements _$ShotCopyWith<$Res> {
  __$ShotCopyWithImpl(this._self, this._then);

  final _Shot _self;
  final $Res Function(_Shot) _then;

/// Create a copy of Shot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sending = null,Object? frozen = freezed,}) {
  return _then(_Shot(
sending: null == sending ? _self.sending : sending // ignore: cast_nullable_to_non_nullable
as bool,frozen: freezed == frozen ? _self.frozen : frozen // ignore: cast_nullable_to_non_nullable
as pb.MatchView?,
  ));
}


}

// dart format on
