// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Figures {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Figures);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Figures()';
}


}

/// @nodoc
class $FiguresCopyWith<$Res>  {
$FiguresCopyWith(Figures _, $Res Function(Figures) __);
}


/// Adds pattern-matching-related methods to [Figures].
extension FiguresPatterns on Figures {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Counting value)?  counting,TResult Function( Counted value)?  counted,TResult Function( Uncounted value)?  uncounted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Counting() when counting != null:
return counting(_that);case Counted() when counted != null:
return counted(_that);case Uncounted() when uncounted != null:
return uncounted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Counting value)  counting,required TResult Function( Counted value)  counted,required TResult Function( Uncounted value)  uncounted,}){
final _that = this;
switch (_that) {
case Counting():
return counting(_that);case Counted():
return counted(_that);case Uncounted():
return uncounted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Counting value)?  counting,TResult? Function( Counted value)?  counted,TResult? Function( Uncounted value)?  uncounted,}){
final _that = this;
switch (_that) {
case Counting() when counting != null:
return counting(_that);case Counted() when counted != null:
return counted(_that);case Uncounted() when uncounted != null:
return uncounted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  counting,TResult Function( lobby.GetStatsResponse figures)?  counted,TResult Function()?  uncounted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Counting() when counting != null:
return counting();case Counted() when counted != null:
return counted(_that.figures);case Uncounted() when uncounted != null:
return uncounted();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  counting,required TResult Function( lobby.GetStatsResponse figures)  counted,required TResult Function()  uncounted,}) {final _that = this;
switch (_that) {
case Counting():
return counting();case Counted():
return counted(_that.figures);case Uncounted():
return uncounted();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  counting,TResult? Function( lobby.GetStatsResponse figures)?  counted,TResult? Function()?  uncounted,}) {final _that = this;
switch (_that) {
case Counting() when counting != null:
return counting();case Counted() when counted != null:
return counted(_that.figures);case Uncounted() when uncounted != null:
return uncounted();case _:
  return null;

}
}

}

/// @nodoc


class Counting implements Figures {
  const Counting();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Counting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Figures.counting()';
}


}




/// @nodoc


class Counted implements Figures {
  const Counted(this.figures);
  

 final  lobby.GetStatsResponse figures;

/// Create a copy of Figures
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountedCopyWith<Counted> get copyWith => _$CountedCopyWithImpl<Counted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Counted&&(identical(other.figures, figures) || other.figures == figures));
}


@override
int get hashCode => Object.hash(runtimeType,figures);

@override
String toString() {
  return 'Figures.counted(figures: $figures)';
}


}

/// @nodoc
abstract mixin class $CountedCopyWith<$Res> implements $FiguresCopyWith<$Res> {
  factory $CountedCopyWith(Counted value, $Res Function(Counted) _then) = _$CountedCopyWithImpl;
@useResult
$Res call({
 lobby.GetStatsResponse figures
});




}
/// @nodoc
class _$CountedCopyWithImpl<$Res>
    implements $CountedCopyWith<$Res> {
  _$CountedCopyWithImpl(this._self, this._then);

  final Counted _self;
  final $Res Function(Counted) _then;

/// Create a copy of Figures
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? figures = null,}) {
  return _then(Counted(
null == figures ? _self.figures : figures // ignore: cast_nullable_to_non_nullable
as lobby.GetStatsResponse,
  ));
}


}

/// @nodoc


class Uncounted implements Figures {
  const Uncounted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Uncounted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Figures.uncounted()';
}


}




// dart format on
