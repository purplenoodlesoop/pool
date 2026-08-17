// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Identity {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Identity);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Identity()';
}


}

/// @nodoc
class $IdentityCopyWith<$Res>  {
$IdentityCopyWith(Identity _, $Res Function(Identity) __);
}


/// Adds pattern-matching-related methods to [Identity].
extension IdentityPatterns on Identity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Minting value)?  minting,TResult Function( Known value)?  known,TResult Function( Stranded value)?  stranded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Minting() when minting != null:
return minting(_that);case Known() when known != null:
return known(_that);case Stranded() when stranded != null:
return stranded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Minting value)  minting,required TResult Function( Known value)  known,required TResult Function( Stranded value)  stranded,}){
final _that = this;
switch (_that) {
case Minting():
return minting(_that);case Known():
return known(_that);case Stranded():
return stranded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Minting value)?  minting,TResult? Function( Known value)?  known,TResult? Function( Stranded value)?  stranded,}){
final _that = this;
switch (_that) {
case Minting() when minting != null:
return minting(_that);case Known() when known != null:
return known(_that);case Stranded() when stranded != null:
return stranded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  minting,TResult Function( Session session)?  known,TResult Function( Object error)?  stranded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Minting() when minting != null:
return minting();case Known() when known != null:
return known(_that.session);case Stranded() when stranded != null:
return stranded(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  minting,required TResult Function( Session session)  known,required TResult Function( Object error)  stranded,}) {final _that = this;
switch (_that) {
case Minting():
return minting();case Known():
return known(_that.session);case Stranded():
return stranded(_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  minting,TResult? Function( Session session)?  known,TResult? Function( Object error)?  stranded,}) {final _that = this;
switch (_that) {
case Minting() when minting != null:
return minting();case Known() when known != null:
return known(_that.session);case Stranded() when stranded != null:
return stranded(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class Minting implements Identity {
  const Minting();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Minting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Identity.minting()';
}


}




/// @nodoc


class Known implements Identity {
  const Known(this.session);
  

 final  Session session;

/// Create a copy of Identity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KnownCopyWith<Known> get copyWith => _$KnownCopyWithImpl<Known>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Known&&(identical(other.session, session) || other.session == session));
}


@override
int get hashCode => Object.hash(runtimeType,session);

@override
String toString() {
  return 'Identity.known(session: $session)';
}


}

/// @nodoc
abstract mixin class $KnownCopyWith<$Res> implements $IdentityCopyWith<$Res> {
  factory $KnownCopyWith(Known value, $Res Function(Known) _then) = _$KnownCopyWithImpl;
@useResult
$Res call({
 Session session
});


$SessionCopyWith<$Res> get session;

}
/// @nodoc
class _$KnownCopyWithImpl<$Res>
    implements $KnownCopyWith<$Res> {
  _$KnownCopyWithImpl(this._self, this._then);

  final Known _self;
  final $Res Function(Known) _then;

/// Create a copy of Identity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? session = null,}) {
  return _then(Known(
null == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as Session,
  ));
}

/// Create a copy of Identity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionCopyWith<$Res> get session {
  
  return $SessionCopyWith<$Res>(_self.session, (value) {
    return _then(_self.copyWith(session: value));
  });
}
}

/// @nodoc


class Stranded implements Identity {
  const Stranded(this.error);
  

 final  Object error;

/// Create a copy of Identity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StrandedCopyWith<Stranded> get copyWith => _$StrandedCopyWithImpl<Stranded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Stranded&&const DeepCollectionEquality().equals(other.error, error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(error));

@override
String toString() {
  return 'Identity.stranded(error: $error)';
}


}

/// @nodoc
abstract mixin class $StrandedCopyWith<$Res> implements $IdentityCopyWith<$Res> {
  factory $StrandedCopyWith(Stranded value, $Res Function(Stranded) _then) = _$StrandedCopyWithImpl;
@useResult
$Res call({
 Object error
});




}
/// @nodoc
class _$StrandedCopyWithImpl<$Res>
    implements $StrandedCopyWith<$Res> {
  _$StrandedCopyWithImpl(this._self, this._then);

  final Stranded _self;
  final $Res Function(Stranded) _then;

/// Create a copy of Identity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(Stranded(
null == error ? _self.error : error ,
  ));
}


}

/// @nodoc
mixin _$Destination {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Destination);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Destination()';
}


}

/// @nodoc
class $DestinationCopyWith<$Res>  {
$DestinationCopyWith(Destination _, $Res Function(Destination) __);
}


/// Adds pattern-matching-related methods to [Destination].
extension DestinationPatterns on Destination {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AtLobby value)?  lobby,TResult Function( AtTable value)?  table,TResult Function( AtRecord value)?  record,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AtLobby() when lobby != null:
return lobby(_that);case AtTable() when table != null:
return table(_that);case AtRecord() when record != null:
return record(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AtLobby value)  lobby,required TResult Function( AtTable value)  table,required TResult Function( AtRecord value)  record,}){
final _that = this;
switch (_that) {
case AtLobby():
return lobby(_that);case AtTable():
return table(_that);case AtRecord():
return record(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AtLobby value)?  lobby,TResult? Function( AtTable value)?  table,TResult? Function( AtRecord value)?  record,}){
final _that = this;
switch (_that) {
case AtLobby() when lobby != null:
return lobby(_that);case AtTable() when table != null:
return table(_that);case AtRecord() when record != null:
return record(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  lobby,TResult Function( String matchId)?  table,TResult Function()?  record,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AtLobby() when lobby != null:
return lobby();case AtTable() when table != null:
return table(_that.matchId);case AtRecord() when record != null:
return record();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  lobby,required TResult Function( String matchId)  table,required TResult Function()  record,}) {final _that = this;
switch (_that) {
case AtLobby():
return lobby();case AtTable():
return table(_that.matchId);case AtRecord():
return record();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  lobby,TResult? Function( String matchId)?  table,TResult? Function()?  record,}) {final _that = this;
switch (_that) {
case AtLobby() when lobby != null:
return lobby();case AtTable() when table != null:
return table(_that.matchId);case AtRecord() when record != null:
return record();case _:
  return null;

}
}

}

/// @nodoc


class AtLobby implements Destination {
  const AtLobby();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AtLobby);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Destination.lobby()';
}


}




/// @nodoc


class AtTable implements Destination {
  const AtTable(this.matchId);
  

 final  String matchId;

/// Create a copy of Destination
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AtTableCopyWith<AtTable> get copyWith => _$AtTableCopyWithImpl<AtTable>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AtTable&&(identical(other.matchId, matchId) || other.matchId == matchId));
}


@override
int get hashCode => Object.hash(runtimeType,matchId);

@override
String toString() {
  return 'Destination.table(matchId: $matchId)';
}


}

/// @nodoc
abstract mixin class $AtTableCopyWith<$Res> implements $DestinationCopyWith<$Res> {
  factory $AtTableCopyWith(AtTable value, $Res Function(AtTable) _then) = _$AtTableCopyWithImpl;
@useResult
$Res call({
 String matchId
});




}
/// @nodoc
class _$AtTableCopyWithImpl<$Res>
    implements $AtTableCopyWith<$Res> {
  _$AtTableCopyWithImpl(this._self, this._then);

  final AtTable _self;
  final $Res Function(AtTable) _then;

/// Create a copy of Destination
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? matchId = null,}) {
  return _then(AtTable(
null == matchId ? _self.matchId : matchId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AtRecord implements Destination {
  const AtRecord();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AtRecord);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Destination.record()';
}


}




// dart format on
