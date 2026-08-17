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
mixin _$Cue {

 Aim get aim;/// Whether this shot has been lined up, which is what puts the cue and
/// the aiming line on the felt.
 bool get aiming;/// Where the cue ball is being put, while the player has it in hand.
 Offset? get placing;/// Whether this gesture moves the ball rather than aiming.
///
/// Having ball in hand must not cost you the ability to aim, which is
/// what happens if every drag repositions the ball. Grabbing the cue ball
/// moves it; dragging anywhere else lines the shot up — the same split a
/// player makes with their hand on a real table.
 bool get moving;/// The pocket named for the eight, which is the only called shot.
 int? get called;
/// Create a copy of Cue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CueCopyWith<Cue> get copyWith => _$CueCopyWithImpl<Cue>(this as Cue, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Cue&&(identical(other.aim, aim) || other.aim == aim)&&(identical(other.aiming, aiming) || other.aiming == aiming)&&(identical(other.placing, placing) || other.placing == placing)&&(identical(other.moving, moving) || other.moving == moving)&&(identical(other.called, called) || other.called == called));
}


@override
int get hashCode => Object.hash(runtimeType,aim,aiming,placing,moving,called);

@override
String toString() {
  return 'Cue(aim: $aim, aiming: $aiming, placing: $placing, moving: $moving, called: $called)';
}


}

/// @nodoc
abstract mixin class $CueCopyWith<$Res>  {
  factory $CueCopyWith(Cue value, $Res Function(Cue) _then) = _$CueCopyWithImpl;
@useResult
$Res call({
 Aim aim, bool aiming, Offset? placing, bool moving, int? called
});


$AimCopyWith<$Res> get aim;

}
/// @nodoc
class _$CueCopyWithImpl<$Res>
    implements $CueCopyWith<$Res> {
  _$CueCopyWithImpl(this._self, this._then);

  final Cue _self;
  final $Res Function(Cue) _then;

/// Create a copy of Cue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? aim = null,Object? aiming = null,Object? placing = freezed,Object? moving = null,Object? called = freezed,}) {
  return _then(_self.copyWith(
aim: null == aim ? _self.aim : aim // ignore: cast_nullable_to_non_nullable
as Aim,aiming: null == aiming ? _self.aiming : aiming // ignore: cast_nullable_to_non_nullable
as bool,placing: freezed == placing ? _self.placing : placing // ignore: cast_nullable_to_non_nullable
as Offset?,moving: null == moving ? _self.moving : moving // ignore: cast_nullable_to_non_nullable
as bool,called: freezed == called ? _self.called : called // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Aim aim,  bool aiming,  Offset? placing,  bool moving,  int? called)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Cue() when $default != null:
return $default(_that.aim,_that.aiming,_that.placing,_that.moving,_that.called);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Aim aim,  bool aiming,  Offset? placing,  bool moving,  int? called)  $default,) {final _that = this;
switch (_that) {
case _Cue():
return $default(_that.aim,_that.aiming,_that.placing,_that.moving,_that.called);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Aim aim,  bool aiming,  Offset? placing,  bool moving,  int? called)?  $default,) {final _that = this;
switch (_that) {
case _Cue() when $default != null:
return $default(_that.aim,_that.aiming,_that.placing,_that.moving,_that.called);case _:
  return null;

}
}

}

/// @nodoc


class _Cue extends Cue {
  const _Cue({required this.aim, required this.aiming, required this.placing, required this.moving, required this.called}): super._();
  

@override final  Aim aim;
/// Whether this shot has been lined up, which is what puts the cue and
/// the aiming line on the felt.
@override final  bool aiming;
/// Where the cue ball is being put, while the player has it in hand.
@override final  Offset? placing;
/// Whether this gesture moves the ball rather than aiming.
///
/// Having ball in hand must not cost you the ability to aim, which is
/// what happens if every drag repositions the ball. Grabbing the cue ball
/// moves it; dragging anywhere else lines the shot up — the same split a
/// player makes with their hand on a real table.
@override final  bool moving;
/// The pocket named for the eight, which is the only called shot.
@override final  int? called;

/// Create a copy of Cue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CueCopyWith<_Cue> get copyWith => __$CueCopyWithImpl<_Cue>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Cue&&(identical(other.aim, aim) || other.aim == aim)&&(identical(other.aiming, aiming) || other.aiming == aiming)&&(identical(other.placing, placing) || other.placing == placing)&&(identical(other.moving, moving) || other.moving == moving)&&(identical(other.called, called) || other.called == called));
}


@override
int get hashCode => Object.hash(runtimeType,aim,aiming,placing,moving,called);

@override
String toString() {
  return 'Cue(aim: $aim, aiming: $aiming, placing: $placing, moving: $moving, called: $called)';
}


}

/// @nodoc
abstract mixin class _$CueCopyWith<$Res> implements $CueCopyWith<$Res> {
  factory _$CueCopyWith(_Cue value, $Res Function(_Cue) _then) = __$CueCopyWithImpl;
@override @useResult
$Res call({
 Aim aim, bool aiming, Offset? placing, bool moving, int? called
});


@override $AimCopyWith<$Res> get aim;

}
/// @nodoc
class __$CueCopyWithImpl<$Res>
    implements _$CueCopyWith<$Res> {
  __$CueCopyWithImpl(this._self, this._then);

  final _Cue _self;
  final $Res Function(_Cue) _then;

/// Create a copy of Cue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? aim = null,Object? aiming = null,Object? placing = freezed,Object? moving = null,Object? called = freezed,}) {
  return _then(_Cue(
aim: null == aim ? _self.aim : aim // ignore: cast_nullable_to_non_nullable
as Aim,aiming: null == aiming ? _self.aiming : aiming // ignore: cast_nullable_to_non_nullable
as bool,placing: freezed == placing ? _self.placing : placing // ignore: cast_nullable_to_non_nullable
as Offset?,moving: null == moving ? _self.moving : moving // ignore: cast_nullable_to_non_nullable
as bool,called: freezed == called ? _self.called : called // ignore: cast_nullable_to_non_nullable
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
