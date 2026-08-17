// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'playback.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Trajectory {

 Map<int, List<pb.Segment>> get tracks; List<pb.Event> get events; double get duration;
/// Create a copy of Trajectory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrajectoryCopyWith<Trajectory> get copyWith => _$TrajectoryCopyWithImpl<Trajectory>(this as Trajectory, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Trajectory&&const DeepCollectionEquality().equals(other.tracks, tracks)&&const DeepCollectionEquality().equals(other.events, events)&&(identical(other.duration, duration) || other.duration == duration));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(tracks),const DeepCollectionEquality().hash(events),duration);

@override
String toString() {
  return 'Trajectory(tracks: $tracks, events: $events, duration: $duration)';
}


}

/// @nodoc
abstract mixin class $TrajectoryCopyWith<$Res>  {
  factory $TrajectoryCopyWith(Trajectory value, $Res Function(Trajectory) _then) = _$TrajectoryCopyWithImpl;
@useResult
$Res call({
 Map<int, List<pb.Segment>> tracks, List<pb.Event> events, double duration
});




}
/// @nodoc
class _$TrajectoryCopyWithImpl<$Res>
    implements $TrajectoryCopyWith<$Res> {
  _$TrajectoryCopyWithImpl(this._self, this._then);

  final Trajectory _self;
  final $Res Function(Trajectory) _then;

/// Create a copy of Trajectory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tracks = null,Object? events = null,Object? duration = null,}) {
  return _then(_self.copyWith(
tracks: null == tracks ? _self.tracks : tracks // ignore: cast_nullable_to_non_nullable
as Map<int, List<pb.Segment>>,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as List<pb.Event>,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Trajectory].
extension TrajectoryPatterns on Trajectory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Trajectory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Trajectory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Trajectory value)  $default,){
final _that = this;
switch (_that) {
case _Trajectory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Trajectory value)?  $default,){
final _that = this;
switch (_that) {
case _Trajectory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<int, List<pb.Segment>> tracks,  List<pb.Event> events,  double duration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Trajectory() when $default != null:
return $default(_that.tracks,_that.events,_that.duration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<int, List<pb.Segment>> tracks,  List<pb.Event> events,  double duration)  $default,) {final _that = this;
switch (_that) {
case _Trajectory():
return $default(_that.tracks,_that.events,_that.duration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<int, List<pb.Segment>> tracks,  List<pb.Event> events,  double duration)?  $default,) {final _that = this;
switch (_that) {
case _Trajectory() when $default != null:
return $default(_that.tracks,_that.events,_that.duration);case _:
  return null;

}
}

}

/// @nodoc


class _Trajectory extends Trajectory {
  const _Trajectory({required final  Map<int, List<pb.Segment>> tracks, required final  List<pb.Event> events, required this.duration}): _tracks = tracks,_events = events,super._();
  

 final  Map<int, List<pb.Segment>> _tracks;
@override Map<int, List<pb.Segment>> get tracks {
  if (_tracks is EqualUnmodifiableMapView) return _tracks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tracks);
}

 final  List<pb.Event> _events;
@override List<pb.Event> get events {
  if (_events is EqualUnmodifiableListView) return _events;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_events);
}

@override final  double duration;

/// Create a copy of Trajectory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrajectoryCopyWith<_Trajectory> get copyWith => __$TrajectoryCopyWithImpl<_Trajectory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Trajectory&&const DeepCollectionEquality().equals(other._tracks, _tracks)&&const DeepCollectionEquality().equals(other._events, _events)&&(identical(other.duration, duration) || other.duration == duration));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_tracks),const DeepCollectionEquality().hash(_events),duration);

@override
String toString() {
  return 'Trajectory(tracks: $tracks, events: $events, duration: $duration)';
}


}

/// @nodoc
abstract mixin class _$TrajectoryCopyWith<$Res> implements $TrajectoryCopyWith<$Res> {
  factory _$TrajectoryCopyWith(_Trajectory value, $Res Function(_Trajectory) _then) = __$TrajectoryCopyWithImpl;
@override @useResult
$Res call({
 Map<int, List<pb.Segment>> tracks, List<pb.Event> events, double duration
});




}
/// @nodoc
class __$TrajectoryCopyWithImpl<$Res>
    implements _$TrajectoryCopyWith<$Res> {
  __$TrajectoryCopyWithImpl(this._self, this._then);

  final _Trajectory _self;
  final $Res Function(_Trajectory) _then;

/// Create a copy of Trajectory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tracks = null,Object? events = null,Object? duration = null,}) {
  return _then(_Trajectory(
tracks: null == tracks ? _self._tracks : tracks // ignore: cast_nullable_to_non_nullable
as Map<int, List<pb.Segment>>,events: null == events ? _self._events : events // ignore: cast_nullable_to_non_nullable
as List<pb.Event>,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$BallRotation {

 double get w; double get x; double get y; double get z;
/// Create a copy of BallRotation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BallRotationCopyWith<BallRotation> get copyWith => _$BallRotationCopyWithImpl<BallRotation>(this as BallRotation, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BallRotation&&(identical(other.w, w) || other.w == w)&&(identical(other.x, x) || other.x == x)&&(identical(other.y, y) || other.y == y)&&(identical(other.z, z) || other.z == z));
}


@override
int get hashCode => Object.hash(runtimeType,w,x,y,z);

@override
String toString() {
  return 'BallRotation(w: $w, x: $x, y: $y, z: $z)';
}


}

/// @nodoc
abstract mixin class $BallRotationCopyWith<$Res>  {
  factory $BallRotationCopyWith(BallRotation value, $Res Function(BallRotation) _then) = _$BallRotationCopyWithImpl;
@useResult
$Res call({
 double w, double x, double y, double z
});




}
/// @nodoc
class _$BallRotationCopyWithImpl<$Res>
    implements $BallRotationCopyWith<$Res> {
  _$BallRotationCopyWithImpl(this._self, this._then);

  final BallRotation _self;
  final $Res Function(BallRotation) _then;

/// Create a copy of BallRotation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? w = null,Object? x = null,Object? y = null,Object? z = null,}) {
  return _then(_self.copyWith(
w: null == w ? _self.w : w // ignore: cast_nullable_to_non_nullable
as double,x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,y: null == y ? _self.y : y // ignore: cast_nullable_to_non_nullable
as double,z: null == z ? _self.z : z // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [BallRotation].
extension BallRotationPatterns on BallRotation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BallRotation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BallRotation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BallRotation value)  $default,){
final _that = this;
switch (_that) {
case _BallRotation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BallRotation value)?  $default,){
final _that = this;
switch (_that) {
case _BallRotation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double w,  double x,  double y,  double z)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BallRotation() when $default != null:
return $default(_that.w,_that.x,_that.y,_that.z);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double w,  double x,  double y,  double z)  $default,) {final _that = this;
switch (_that) {
case _BallRotation():
return $default(_that.w,_that.x,_that.y,_that.z);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double w,  double x,  double y,  double z)?  $default,) {final _that = this;
switch (_that) {
case _BallRotation() when $default != null:
return $default(_that.w,_that.x,_that.y,_that.z);case _:
  return null;

}
}

}

/// @nodoc


class _BallRotation extends BallRotation {
  const _BallRotation({this.w = 1.0, this.x = 0.0, this.y = 0.0, this.z = 0.0}): super._();
  

@override@JsonKey() final  double w;
@override@JsonKey() final  double x;
@override@JsonKey() final  double y;
@override@JsonKey() final  double z;

/// Create a copy of BallRotation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BallRotationCopyWith<_BallRotation> get copyWith => __$BallRotationCopyWithImpl<_BallRotation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BallRotation&&(identical(other.w, w) || other.w == w)&&(identical(other.x, x) || other.x == x)&&(identical(other.y, y) || other.y == y)&&(identical(other.z, z) || other.z == z));
}


@override
int get hashCode => Object.hash(runtimeType,w,x,y,z);

@override
String toString() {
  return 'BallRotation(w: $w, x: $x, y: $y, z: $z)';
}


}

/// @nodoc
abstract mixin class _$BallRotationCopyWith<$Res> implements $BallRotationCopyWith<$Res> {
  factory _$BallRotationCopyWith(_BallRotation value, $Res Function(_BallRotation) _then) = __$BallRotationCopyWithImpl;
@override @useResult
$Res call({
 double w, double x, double y, double z
});




}
/// @nodoc
class __$BallRotationCopyWithImpl<$Res>
    implements _$BallRotationCopyWith<$Res> {
  __$BallRotationCopyWithImpl(this._self, this._then);

  final _BallRotation _self;
  final $Res Function(_BallRotation) _then;

/// Create a copy of BallRotation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? w = null,Object? x = null,Object? y = null,Object? z = null,}) {
  return _then(_BallRotation(
w: null == w ? _self.w : w // ignore: cast_nullable_to_non_nullable
as double,x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,y: null == y ? _self.y : y // ignore: cast_nullable_to_non_nullable
as double,z: null == z ? _self.z : z // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$Playback {

 Trajectory get trajectory; double get elapsed; Map<int, BallRotation> get orientations;/// How many events have already been handed to the caller. Kept so that
/// advancing stays a pure function of the previous position.
 int get eventCursor;
/// Create a copy of Playback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaybackCopyWith<Playback> get copyWith => _$PlaybackCopyWithImpl<Playback>(this as Playback, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Playback&&(identical(other.trajectory, trajectory) || other.trajectory == trajectory)&&(identical(other.elapsed, elapsed) || other.elapsed == elapsed)&&const DeepCollectionEquality().equals(other.orientations, orientations)&&(identical(other.eventCursor, eventCursor) || other.eventCursor == eventCursor));
}


@override
int get hashCode => Object.hash(runtimeType,trajectory,elapsed,const DeepCollectionEquality().hash(orientations),eventCursor);

@override
String toString() {
  return 'Playback(trajectory: $trajectory, elapsed: $elapsed, orientations: $orientations, eventCursor: $eventCursor)';
}


}

/// @nodoc
abstract mixin class $PlaybackCopyWith<$Res>  {
  factory $PlaybackCopyWith(Playback value, $Res Function(Playback) _then) = _$PlaybackCopyWithImpl;
@useResult
$Res call({
 Trajectory trajectory, double elapsed, Map<int, BallRotation> orientations, int eventCursor
});


$TrajectoryCopyWith<$Res> get trajectory;

}
/// @nodoc
class _$PlaybackCopyWithImpl<$Res>
    implements $PlaybackCopyWith<$Res> {
  _$PlaybackCopyWithImpl(this._self, this._then);

  final Playback _self;
  final $Res Function(Playback) _then;

/// Create a copy of Playback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? trajectory = null,Object? elapsed = null,Object? orientations = null,Object? eventCursor = null,}) {
  return _then(_self.copyWith(
trajectory: null == trajectory ? _self.trajectory : trajectory // ignore: cast_nullable_to_non_nullable
as Trajectory,elapsed: null == elapsed ? _self.elapsed : elapsed // ignore: cast_nullable_to_non_nullable
as double,orientations: null == orientations ? _self.orientations : orientations // ignore: cast_nullable_to_non_nullable
as Map<int, BallRotation>,eventCursor: null == eventCursor ? _self.eventCursor : eventCursor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of Playback
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrajectoryCopyWith<$Res> get trajectory {
  
  return $TrajectoryCopyWith<$Res>(_self.trajectory, (value) {
    return _then(_self.copyWith(trajectory: value));
  });
}
}


/// Adds pattern-matching-related methods to [Playback].
extension PlaybackPatterns on Playback {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Playback value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Playback() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Playback value)  $default,){
final _that = this;
switch (_that) {
case _Playback():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Playback value)?  $default,){
final _that = this;
switch (_that) {
case _Playback() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Trajectory trajectory,  double elapsed,  Map<int, BallRotation> orientations,  int eventCursor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Playback() when $default != null:
return $default(_that.trajectory,_that.elapsed,_that.orientations,_that.eventCursor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Trajectory trajectory,  double elapsed,  Map<int, BallRotation> orientations,  int eventCursor)  $default,) {final _that = this;
switch (_that) {
case _Playback():
return $default(_that.trajectory,_that.elapsed,_that.orientations,_that.eventCursor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Trajectory trajectory,  double elapsed,  Map<int, BallRotation> orientations,  int eventCursor)?  $default,) {final _that = this;
switch (_that) {
case _Playback() when $default != null:
return $default(_that.trajectory,_that.elapsed,_that.orientations,_that.eventCursor);case _:
  return null;

}
}

}

/// @nodoc


class _Playback extends Playback {
  const _Playback({required this.trajectory, required this.elapsed, required final  Map<int, BallRotation> orientations, required this.eventCursor}): _orientations = orientations,super._();
  

@override final  Trajectory trajectory;
@override final  double elapsed;
 final  Map<int, BallRotation> _orientations;
@override Map<int, BallRotation> get orientations {
  if (_orientations is EqualUnmodifiableMapView) return _orientations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_orientations);
}

/// How many events have already been handed to the caller. Kept so that
/// advancing stays a pure function of the previous position.
@override final  int eventCursor;

/// Create a copy of Playback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaybackCopyWith<_Playback> get copyWith => __$PlaybackCopyWithImpl<_Playback>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Playback&&(identical(other.trajectory, trajectory) || other.trajectory == trajectory)&&(identical(other.elapsed, elapsed) || other.elapsed == elapsed)&&const DeepCollectionEquality().equals(other._orientations, _orientations)&&(identical(other.eventCursor, eventCursor) || other.eventCursor == eventCursor));
}


@override
int get hashCode => Object.hash(runtimeType,trajectory,elapsed,const DeepCollectionEquality().hash(_orientations),eventCursor);

@override
String toString() {
  return 'Playback(trajectory: $trajectory, elapsed: $elapsed, orientations: $orientations, eventCursor: $eventCursor)';
}


}

/// @nodoc
abstract mixin class _$PlaybackCopyWith<$Res> implements $PlaybackCopyWith<$Res> {
  factory _$PlaybackCopyWith(_Playback value, $Res Function(_Playback) _then) = __$PlaybackCopyWithImpl;
@override @useResult
$Res call({
 Trajectory trajectory, double elapsed, Map<int, BallRotation> orientations, int eventCursor
});


@override $TrajectoryCopyWith<$Res> get trajectory;

}
/// @nodoc
class __$PlaybackCopyWithImpl<$Res>
    implements _$PlaybackCopyWith<$Res> {
  __$PlaybackCopyWithImpl(this._self, this._then);

  final _Playback _self;
  final $Res Function(_Playback) _then;

/// Create a copy of Playback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? trajectory = null,Object? elapsed = null,Object? orientations = null,Object? eventCursor = null,}) {
  return _then(_Playback(
trajectory: null == trajectory ? _self.trajectory : trajectory // ignore: cast_nullable_to_non_nullable
as Trajectory,elapsed: null == elapsed ? _self.elapsed : elapsed // ignore: cast_nullable_to_non_nullable
as double,orientations: null == orientations ? _self._orientations : orientations // ignore: cast_nullable_to_non_nullable
as Map<int, BallRotation>,eventCursor: null == eventCursor ? _self.eventCursor : eventCursor // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of Playback
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrajectoryCopyWith<$Res> get trajectory {
  
  return $TrajectoryCopyWith<$Res>(_self.trajectory, (value) {
    return _then(_self.copyWith(trajectory: value));
  });
}
}

// dart format on
