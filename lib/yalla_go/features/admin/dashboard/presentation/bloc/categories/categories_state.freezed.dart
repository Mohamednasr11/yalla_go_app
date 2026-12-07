// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'categories_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoriesNumberState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoriesNumberState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CategoriesNumberState()';
}


}

/// @nodoc
class $CategoriesNumberStateCopyWith<$Res>  {
$CategoriesNumberStateCopyWith(CategoriesNumberState _, $Res Function(CategoriesNumberState) __);
}


/// Adds pattern-matching-related methods to [CategoriesNumberState].
extension CategoriesNumberStatePatterns on CategoriesNumberState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CategoriesNumberLoadingState value)?  loading,TResult Function( CategoriesNumberSuccessState value)?  success,TResult Function( CategoriesNumberErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CategoriesNumberLoadingState() when loading != null:
return loading(_that);case CategoriesNumberSuccessState() when success != null:
return success(_that);case CategoriesNumberErrorState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CategoriesNumberLoadingState value)  loading,required TResult Function( CategoriesNumberSuccessState value)  success,required TResult Function( CategoriesNumberErrorState value)  error,}){
final _that = this;
switch (_that) {
case CategoriesNumberLoadingState():
return loading(_that);case CategoriesNumberSuccessState():
return success(_that);case CategoriesNumberErrorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CategoriesNumberLoadingState value)?  loading,TResult? Function( CategoriesNumberSuccessState value)?  success,TResult? Function( CategoriesNumberErrorState value)?  error,}){
final _that = this;
switch (_that) {
case CategoriesNumberLoadingState() when loading != null:
return loading(_that);case CategoriesNumberSuccessState() when success != null:
return success(_that);case CategoriesNumberErrorState() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( String categoriesCount)?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CategoriesNumberLoadingState() when loading != null:
return loading();case CategoriesNumberSuccessState() when success != null:
return success(_that.categoriesCount);case CategoriesNumberErrorState() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( String categoriesCount)  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case CategoriesNumberLoadingState():
return loading();case CategoriesNumberSuccessState():
return success(_that.categoriesCount);case CategoriesNumberErrorState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( String categoriesCount)?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case CategoriesNumberLoadingState() when loading != null:
return loading();case CategoriesNumberSuccessState() when success != null:
return success(_that.categoriesCount);case CategoriesNumberErrorState() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class CategoriesNumberLoadingState implements CategoriesNumberState {
  const CategoriesNumberLoadingState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoriesNumberLoadingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CategoriesNumberState.loading()';
}


}




/// @nodoc


class CategoriesNumberSuccessState implements CategoriesNumberState {
  const CategoriesNumberSuccessState({required this.categoriesCount});
  

 final  String categoriesCount;

/// Create a copy of CategoriesNumberState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoriesNumberSuccessStateCopyWith<CategoriesNumberSuccessState> get copyWith => _$CategoriesNumberSuccessStateCopyWithImpl<CategoriesNumberSuccessState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoriesNumberSuccessState&&(identical(other.categoriesCount, categoriesCount) || other.categoriesCount == categoriesCount));
}


@override
int get hashCode => Object.hash(runtimeType,categoriesCount);

@override
String toString() {
  return 'CategoriesNumberState.success(categoriesCount: $categoriesCount)';
}


}

/// @nodoc
abstract mixin class $CategoriesNumberSuccessStateCopyWith<$Res> implements $CategoriesNumberStateCopyWith<$Res> {
  factory $CategoriesNumberSuccessStateCopyWith(CategoriesNumberSuccessState value, $Res Function(CategoriesNumberSuccessState) _then) = _$CategoriesNumberSuccessStateCopyWithImpl;
@useResult
$Res call({
 String categoriesCount
});




}
/// @nodoc
class _$CategoriesNumberSuccessStateCopyWithImpl<$Res>
    implements $CategoriesNumberSuccessStateCopyWith<$Res> {
  _$CategoriesNumberSuccessStateCopyWithImpl(this._self, this._then);

  final CategoriesNumberSuccessState _self;
  final $Res Function(CategoriesNumberSuccessState) _then;

/// Create a copy of CategoriesNumberState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? categoriesCount = null,}) {
  return _then(CategoriesNumberSuccessState(
categoriesCount: null == categoriesCount ? _self.categoriesCount : categoriesCount // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CategoriesNumberErrorState implements CategoriesNumberState {
  const CategoriesNumberErrorState({required this.message});
  

 final  String message;

/// Create a copy of CategoriesNumberState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoriesNumberErrorStateCopyWith<CategoriesNumberErrorState> get copyWith => _$CategoriesNumberErrorStateCopyWithImpl<CategoriesNumberErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoriesNumberErrorState&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CategoriesNumberState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $CategoriesNumberErrorStateCopyWith<$Res> implements $CategoriesNumberStateCopyWith<$Res> {
  factory $CategoriesNumberErrorStateCopyWith(CategoriesNumberErrorState value, $Res Function(CategoriesNumberErrorState) _then) = _$CategoriesNumberErrorStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$CategoriesNumberErrorStateCopyWithImpl<$Res>
    implements $CategoriesNumberErrorStateCopyWith<$Res> {
  _$CategoriesNumberErrorStateCopyWithImpl(this._self, this._then);

  final CategoriesNumberErrorState _self;
  final $Res Function(CategoriesNumberErrorState) _then;

/// Create a copy of CategoriesNumberState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(CategoriesNumberErrorState(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
