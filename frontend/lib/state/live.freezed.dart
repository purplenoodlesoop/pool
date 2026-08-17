// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'live.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Live {

/// Whether the subscription is established. Drives the connection dot and
/// nothing else: play is unaffected by being offline except that shots
/// cannot be sent.
 bool get online;/// Every match, most recently touched first. Match views arrive complete
/// rather than as deltas, so applying one is a replacement.
 List<pb.MatchView> get matches; List<lobby.Friend> get friends;/// What this player has chosen to be called, empty if nothing.
 String get nickname;
/// Create a copy of Live
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveCopyWith<Live> get copyWith => _$LiveCopyWithImpl<Live>(this as Live, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Live&&(identical(other.online, online) || other.online == online)&&const DeepCollectionEquality().equals(other.matches, matches)&&const DeepCollectionEquality().equals(other.friends, friends)&&(identical(other.nickname, nickname) || other.nickname == nickname));
}


@override
int get hashCode => Object.hash(runtimeType,online,const DeepCollectionEquality().hash(matches),const DeepCollectionEquality().hash(friends),nickname);

@override
String toString() {
  return 'Live(online: $online, matches: $matches, friends: $friends, nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class $LiveCopyWith<$Res>  {
  factory $LiveCopyWith(Live value, $Res Function(Live) _then) = _$LiveCopyWithImpl;
@useResult
$Res call({
 bool online, List<pb.MatchView> matches, List<lobby.Friend> friends, String nickname
});




}
/// @nodoc
class _$LiveCopyWithImpl<$Res>
    implements $LiveCopyWith<$Res> {
  _$LiveCopyWithImpl(this._self, this._then);

  final Live _self;
  final $Res Function(Live) _then;

/// Create a copy of Live
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? online = null,Object? matches = null,Object? friends = null,Object? nickname = null,}) {
  return _then(_self.copyWith(
online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as bool,matches: null == matches ? _self.matches : matches // ignore: cast_nullable_to_non_nullable
as List<pb.MatchView>,friends: null == friends ? _self.friends : friends // ignore: cast_nullable_to_non_nullable
as List<lobby.Friend>,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Live].
extension LivePatterns on Live {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Live value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Live() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Live value)  $default,){
final _that = this;
switch (_that) {
case _Live():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Live value)?  $default,){
final _that = this;
switch (_that) {
case _Live() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool online,  List<pb.MatchView> matches,  List<lobby.Friend> friends,  String nickname)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Live() when $default != null:
return $default(_that.online,_that.matches,_that.friends,_that.nickname);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool online,  List<pb.MatchView> matches,  List<lobby.Friend> friends,  String nickname)  $default,) {final _that = this;
switch (_that) {
case _Live():
return $default(_that.online,_that.matches,_that.friends,_that.nickname);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool online,  List<pb.MatchView> matches,  List<lobby.Friend> friends,  String nickname)?  $default,) {final _that = this;
switch (_that) {
case _Live() when $default != null:
return $default(_that.online,_that.matches,_that.friends,_that.nickname);case _:
  return null;

}
}

}

/// @nodoc


class _Live extends Live {
  const _Live({required this.online, required final  List<pb.MatchView> matches, required final  List<lobby.Friend> friends, required this.nickname}): _matches = matches,_friends = friends,super._();
  

/// Whether the subscription is established. Drives the connection dot and
/// nothing else: play is unaffected by being offline except that shots
/// cannot be sent.
@override final  bool online;
/// Every match, most recently touched first. Match views arrive complete
/// rather than as deltas, so applying one is a replacement.
 final  List<pb.MatchView> _matches;
/// Every match, most recently touched first. Match views arrive complete
/// rather than as deltas, so applying one is a replacement.
@override List<pb.MatchView> get matches {
  if (_matches is EqualUnmodifiableListView) return _matches;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_matches);
}

 final  List<lobby.Friend> _friends;
@override List<lobby.Friend> get friends {
  if (_friends is EqualUnmodifiableListView) return _friends;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_friends);
}

/// What this player has chosen to be called, empty if nothing.
@override final  String nickname;

/// Create a copy of Live
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LiveCopyWith<_Live> get copyWith => __$LiveCopyWithImpl<_Live>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Live&&(identical(other.online, online) || other.online == online)&&const DeepCollectionEquality().equals(other._matches, _matches)&&const DeepCollectionEquality().equals(other._friends, _friends)&&(identical(other.nickname, nickname) || other.nickname == nickname));
}


@override
int get hashCode => Object.hash(runtimeType,online,const DeepCollectionEquality().hash(_matches),const DeepCollectionEquality().hash(_friends),nickname);

@override
String toString() {
  return 'Live(online: $online, matches: $matches, friends: $friends, nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class _$LiveCopyWith<$Res> implements $LiveCopyWith<$Res> {
  factory _$LiveCopyWith(_Live value, $Res Function(_Live) _then) = __$LiveCopyWithImpl;
@override @useResult
$Res call({
 bool online, List<pb.MatchView> matches, List<lobby.Friend> friends, String nickname
});




}
/// @nodoc
class __$LiveCopyWithImpl<$Res>
    implements _$LiveCopyWith<$Res> {
  __$LiveCopyWithImpl(this._self, this._then);

  final _Live _self;
  final $Res Function(_Live) _then;

/// Create a copy of Live
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? online = null,Object? matches = null,Object? friends = null,Object? nickname = null,}) {
  return _then(_Live(
online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as bool,matches: null == matches ? _self._matches : matches // ignore: cast_nullable_to_non_nullable
as List<pb.MatchView>,friends: null == friends ? _self._friends : friends // ignore: cast_nullable_to_non_nullable
as List<lobby.Friend>,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ShotArrived {

 play.ShotPlayed get shot; pb.MatchView? get before;
/// Create a copy of ShotArrived
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShotArrivedCopyWith<ShotArrived> get copyWith => _$ShotArrivedCopyWithImpl<ShotArrived>(this as ShotArrived, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShotArrived&&(identical(other.shot, shot) || other.shot == shot)&&(identical(other.before, before) || other.before == before));
}


@override
int get hashCode => Object.hash(runtimeType,shot,before);

@override
String toString() {
  return 'ShotArrived(shot: $shot, before: $before)';
}


}

/// @nodoc
abstract mixin class $ShotArrivedCopyWith<$Res>  {
  factory $ShotArrivedCopyWith(ShotArrived value, $Res Function(ShotArrived) _then) = _$ShotArrivedCopyWithImpl;
@useResult
$Res call({
 play.ShotPlayed shot, pb.MatchView? before
});




}
/// @nodoc
class _$ShotArrivedCopyWithImpl<$Res>
    implements $ShotArrivedCopyWith<$Res> {
  _$ShotArrivedCopyWithImpl(this._self, this._then);

  final ShotArrived _self;
  final $Res Function(ShotArrived) _then;

/// Create a copy of ShotArrived
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shot = null,Object? before = freezed,}) {
  return _then(_self.copyWith(
shot: null == shot ? _self.shot : shot // ignore: cast_nullable_to_non_nullable
as play.ShotPlayed,before: freezed == before ? _self.before : before // ignore: cast_nullable_to_non_nullable
as pb.MatchView?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShotArrived].
extension ShotArrivedPatterns on ShotArrived {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShotArrived value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShotArrived() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShotArrived value)  $default,){
final _that = this;
switch (_that) {
case _ShotArrived():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShotArrived value)?  $default,){
final _that = this;
switch (_that) {
case _ShotArrived() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( play.ShotPlayed shot,  pb.MatchView? before)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShotArrived() when $default != null:
return $default(_that.shot,_that.before);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( play.ShotPlayed shot,  pb.MatchView? before)  $default,) {final _that = this;
switch (_that) {
case _ShotArrived():
return $default(_that.shot,_that.before);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( play.ShotPlayed shot,  pb.MatchView? before)?  $default,) {final _that = this;
switch (_that) {
case _ShotArrived() when $default != null:
return $default(_that.shot,_that.before);case _:
  return null;

}
}

}

/// @nodoc


class _ShotArrived implements ShotArrived {
  const _ShotArrived({required this.shot, required this.before});
  

@override final  play.ShotPlayed shot;
@override final  pb.MatchView? before;

/// Create a copy of ShotArrived
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShotArrivedCopyWith<_ShotArrived> get copyWith => __$ShotArrivedCopyWithImpl<_ShotArrived>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShotArrived&&(identical(other.shot, shot) || other.shot == shot)&&(identical(other.before, before) || other.before == before));
}


@override
int get hashCode => Object.hash(runtimeType,shot,before);

@override
String toString() {
  return 'ShotArrived(shot: $shot, before: $before)';
}


}

/// @nodoc
abstract mixin class _$ShotArrivedCopyWith<$Res> implements $ShotArrivedCopyWith<$Res> {
  factory _$ShotArrivedCopyWith(_ShotArrived value, $Res Function(_ShotArrived) _then) = __$ShotArrivedCopyWithImpl;
@override @useResult
$Res call({
 play.ShotPlayed shot, pb.MatchView? before
});




}
/// @nodoc
class __$ShotArrivedCopyWithImpl<$Res>
    implements _$ShotArrivedCopyWith<$Res> {
  __$ShotArrivedCopyWithImpl(this._self, this._then);

  final _ShotArrived _self;
  final $Res Function(_ShotArrived) _then;

/// Create a copy of ShotArrived
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shot = null,Object? before = freezed,}) {
  return _then(_ShotArrived(
shot: null == shot ? _self.shot : shot // ignore: cast_nullable_to_non_nullable
as play.ShotPlayed,before: freezed == before ? _self.before : before // ignore: cast_nullable_to_non_nullable
as pb.MatchView?,
  ));
}


}

// dart format on
