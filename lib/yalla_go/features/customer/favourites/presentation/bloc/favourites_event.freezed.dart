// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favourites_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FavouritesEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavouritesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FavouritesEvent()';
}


}

/// @nodoc
class $FavouritesEventCopyWith<$Res>  {
$FavouritesEventCopyWith(FavouritesEvent _, $Res Function(FavouritesEvent) __);
}


/// Adds pattern-matching-related methods to [FavouritesEvent].
extension FavouritesEventPatterns on FavouritesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadFavourites value)?  loadFavourites,TResult Function( ToggleFavourite value)?  toggleFavourite,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadFavourites() when loadFavourites != null:
return loadFavourites(_that);case ToggleFavourite() when toggleFavourite != null:
return toggleFavourite(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadFavourites value)  loadFavourites,required TResult Function( ToggleFavourite value)  toggleFavourite,}){
final _that = this;
switch (_that) {
case LoadFavourites():
return loadFavourites(_that);case ToggleFavourite():
return toggleFavourite(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadFavourites value)?  loadFavourites,TResult? Function( ToggleFavourite value)?  toggleFavourite,}){
final _that = this;
switch (_that) {
case LoadFavourites() when loadFavourites != null:
return loadFavourites(_that);case ToggleFavourite() when toggleFavourite != null:
return toggleFavourite(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadFavourites,TResult Function( FavouriteEntity product)?  toggleFavourite,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadFavourites() when loadFavourites != null:
return loadFavourites();case ToggleFavourite() when toggleFavourite != null:
return toggleFavourite(_that.product);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadFavourites,required TResult Function( FavouriteEntity product)  toggleFavourite,}) {final _that = this;
switch (_that) {
case LoadFavourites():
return loadFavourites();case ToggleFavourite():
return toggleFavourite(_that.product);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadFavourites,TResult? Function( FavouriteEntity product)?  toggleFavourite,}) {final _that = this;
switch (_that) {
case LoadFavourites() when loadFavourites != null:
return loadFavourites();case ToggleFavourite() when toggleFavourite != null:
return toggleFavourite(_that.product);case _:
  return null;

}
}

}

/// @nodoc


class LoadFavourites implements FavouritesEvent {
  const LoadFavourites();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadFavourites);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FavouritesEvent.loadFavourites()';
}


}




/// @nodoc


class ToggleFavourite implements FavouritesEvent {
  const ToggleFavourite(this.product);
  

 final  FavouriteEntity product;

/// Create a copy of FavouritesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToggleFavouriteCopyWith<ToggleFavourite> get copyWith => _$ToggleFavouriteCopyWithImpl<ToggleFavourite>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToggleFavourite&&(identical(other.product, product) || other.product == product));
}


@override
int get hashCode => Object.hash(runtimeType,product);

@override
String toString() {
  return 'FavouritesEvent.toggleFavourite(product: $product)';
}


}

/// @nodoc
abstract mixin class $ToggleFavouriteCopyWith<$Res> implements $FavouritesEventCopyWith<$Res> {
  factory $ToggleFavouriteCopyWith(ToggleFavourite value, $Res Function(ToggleFavourite) _then) = _$ToggleFavouriteCopyWithImpl;
@useResult
$Res call({
 FavouriteEntity product
});




}
/// @nodoc
class _$ToggleFavouriteCopyWithImpl<$Res>
    implements $ToggleFavouriteCopyWith<$Res> {
  _$ToggleFavouriteCopyWithImpl(this._self, this._then);

  final ToggleFavourite _self;
  final $Res Function(ToggleFavourite) _then;

/// Create a copy of FavouritesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? product = null,}) {
  return _then(ToggleFavourite(
null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as FavouriteEntity,
  ));
}


}

// dart format on
