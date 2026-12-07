// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'products_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductsNumberState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsNumberState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductsNumberState()';
}


}

/// @nodoc
class $ProductsNumberStateCopyWith<$Res>  {
$ProductsNumberStateCopyWith(ProductsNumberState _, $Res Function(ProductsNumberState) __);
}


/// Adds pattern-matching-related methods to [ProductsNumberState].
extension ProductsNumberStatePatterns on ProductsNumberState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProductsNumberLoadingState value)?  loading,TResult Function( ProductsNumberSuccessState value)?  success,TResult Function( ProductsNumberErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProductsNumberLoadingState() when loading != null:
return loading(_that);case ProductsNumberSuccessState() when success != null:
return success(_that);case ProductsNumberErrorState() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProductsNumberLoadingState value)  loading,required TResult Function( ProductsNumberSuccessState value)  success,required TResult Function( ProductsNumberErrorState value)  error,}){
final _that = this;
switch (_that) {
case ProductsNumberLoadingState():
return loading(_that);case ProductsNumberSuccessState():
return success(_that);case ProductsNumberErrorState():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProductsNumberLoadingState value)?  loading,TResult? Function( ProductsNumberSuccessState value)?  success,TResult? Function( ProductsNumberErrorState value)?  error,}){
final _that = this;
switch (_that) {
case ProductsNumberLoadingState() when loading != null:
return loading(_that);case ProductsNumberSuccessState() when success != null:
return success(_that);case ProductsNumberErrorState() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( String productsCount)?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProductsNumberLoadingState() when loading != null:
return loading();case ProductsNumberSuccessState() when success != null:
return success(_that.productsCount);case ProductsNumberErrorState() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( String productsCount)  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case ProductsNumberLoadingState():
return loading();case ProductsNumberSuccessState():
return success(_that.productsCount);case ProductsNumberErrorState():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( String productsCount)?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case ProductsNumberLoadingState() when loading != null:
return loading();case ProductsNumberSuccessState() when success != null:
return success(_that.productsCount);case ProductsNumberErrorState() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class ProductsNumberLoadingState implements ProductsNumberState {
  const ProductsNumberLoadingState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsNumberLoadingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductsNumberState.loading()';
}


}




/// @nodoc


class ProductsNumberSuccessState implements ProductsNumberState {
  const ProductsNumberSuccessState({required this.productsCount});
  

 final  String productsCount;

/// Create a copy of ProductsNumberState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductsNumberSuccessStateCopyWith<ProductsNumberSuccessState> get copyWith => _$ProductsNumberSuccessStateCopyWithImpl<ProductsNumberSuccessState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsNumberSuccessState&&(identical(other.productsCount, productsCount) || other.productsCount == productsCount));
}


@override
int get hashCode => Object.hash(runtimeType,productsCount);

@override
String toString() {
  return 'ProductsNumberState.success(productsCount: $productsCount)';
}


}

/// @nodoc
abstract mixin class $ProductsNumberSuccessStateCopyWith<$Res> implements $ProductsNumberStateCopyWith<$Res> {
  factory $ProductsNumberSuccessStateCopyWith(ProductsNumberSuccessState value, $Res Function(ProductsNumberSuccessState) _then) = _$ProductsNumberSuccessStateCopyWithImpl;
@useResult
$Res call({
 String productsCount
});




}
/// @nodoc
class _$ProductsNumberSuccessStateCopyWithImpl<$Res>
    implements $ProductsNumberSuccessStateCopyWith<$Res> {
  _$ProductsNumberSuccessStateCopyWithImpl(this._self, this._then);

  final ProductsNumberSuccessState _self;
  final $Res Function(ProductsNumberSuccessState) _then;

/// Create a copy of ProductsNumberState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? productsCount = null,}) {
  return _then(ProductsNumberSuccessState(
productsCount: null == productsCount ? _self.productsCount : productsCount // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ProductsNumberErrorState implements ProductsNumberState {
  const ProductsNumberErrorState({required this.message});
  

 final  String message;

/// Create a copy of ProductsNumberState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductsNumberErrorStateCopyWith<ProductsNumberErrorState> get copyWith => _$ProductsNumberErrorStateCopyWithImpl<ProductsNumberErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsNumberErrorState&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ProductsNumberState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ProductsNumberErrorStateCopyWith<$Res> implements $ProductsNumberStateCopyWith<$Res> {
  factory $ProductsNumberErrorStateCopyWith(ProductsNumberErrorState value, $Res Function(ProductsNumberErrorState) _then) = _$ProductsNumberErrorStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ProductsNumberErrorStateCopyWithImpl<$Res>
    implements $ProductsNumberErrorStateCopyWith<$Res> {
  _$ProductsNumberErrorStateCopyWithImpl(this._self, this._then);

  final ProductsNumberErrorState _self;
  final $Res Function(ProductsNumberErrorState) _then;

/// Create a copy of ProductsNumberState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ProductsNumberErrorState(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
