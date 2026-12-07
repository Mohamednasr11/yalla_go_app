// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_category_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateCategoryState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateCategoryState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CreateCategoryState()';
}


}

/// @nodoc
class $CreateCategoryStateCopyWith<$Res>  {
$CreateCategoryStateCopyWith(CreateCategoryState _, $Res Function(CreateCategoryState) __);
}


/// Adds pattern-matching-related methods to [CreateCategoryState].
extension CreateCategoryStatePatterns on CreateCategoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CreateCategoryInitial value)?  initial,TResult Function( CreateCategoryLoading value)?  loading,TResult Function( CreateCategorySuccess value)?  success,TResult Function( CreateCategoryError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CreateCategoryInitial() when initial != null:
return initial(_that);case CreateCategoryLoading() when loading != null:
return loading(_that);case CreateCategorySuccess() when success != null:
return success(_that);case CreateCategoryError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CreateCategoryInitial value)  initial,required TResult Function( CreateCategoryLoading value)  loading,required TResult Function( CreateCategorySuccess value)  success,required TResult Function( CreateCategoryError value)  error,}){
final _that = this;
switch (_that) {
case CreateCategoryInitial():
return initial(_that);case CreateCategoryLoading():
return loading(_that);case CreateCategorySuccess():
return success(_that);case CreateCategoryError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CreateCategoryInitial value)?  initial,TResult? Function( CreateCategoryLoading value)?  loading,TResult? Function( CreateCategorySuccess value)?  success,TResult? Function( CreateCategoryError value)?  error,}){
final _that = this;
switch (_that) {
case CreateCategoryInitial() when initial != null:
return initial(_that);case CreateCategoryLoading() when loading != null:
return loading(_that);case CreateCategorySuccess() when success != null:
return success(_that);case CreateCategoryError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( CreateCategoriesResponse response)?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CreateCategoryInitial() when initial != null:
return initial();case CreateCategoryLoading() when loading != null:
return loading();case CreateCategorySuccess() when success != null:
return success(_that.response);case CreateCategoryError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( CreateCategoriesResponse response)  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case CreateCategoryInitial():
return initial();case CreateCategoryLoading():
return loading();case CreateCategorySuccess():
return success(_that.response);case CreateCategoryError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( CreateCategoriesResponse response)?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case CreateCategoryInitial() when initial != null:
return initial();case CreateCategoryLoading() when loading != null:
return loading();case CreateCategorySuccess() when success != null:
return success(_that.response);case CreateCategoryError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class CreateCategoryInitial implements CreateCategoryState {
  const CreateCategoryInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateCategoryInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CreateCategoryState.initial()';
}


}




/// @nodoc


class CreateCategoryLoading implements CreateCategoryState {
  const CreateCategoryLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateCategoryLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CreateCategoryState.loading()';
}


}




/// @nodoc


class CreateCategorySuccess implements CreateCategoryState {
  const CreateCategorySuccess(this.response);
  

 final  CreateCategoriesResponse response;

/// Create a copy of CreateCategoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateCategorySuccessCopyWith<CreateCategorySuccess> get copyWith => _$CreateCategorySuccessCopyWithImpl<CreateCategorySuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateCategorySuccess&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,response);

@override
String toString() {
  return 'CreateCategoryState.success(response: $response)';
}


}

/// @nodoc
abstract mixin class $CreateCategorySuccessCopyWith<$Res> implements $CreateCategoryStateCopyWith<$Res> {
  factory $CreateCategorySuccessCopyWith(CreateCategorySuccess value, $Res Function(CreateCategorySuccess) _then) = _$CreateCategorySuccessCopyWithImpl;
@useResult
$Res call({
 CreateCategoriesResponse response
});




}
/// @nodoc
class _$CreateCategorySuccessCopyWithImpl<$Res>
    implements $CreateCategorySuccessCopyWith<$Res> {
  _$CreateCategorySuccessCopyWithImpl(this._self, this._then);

  final CreateCategorySuccess _self;
  final $Res Function(CreateCategorySuccess) _then;

/// Create a copy of CreateCategoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? response = null,}) {
  return _then(CreateCategorySuccess(
null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as CreateCategoriesResponse,
  ));
}


}

/// @nodoc


class CreateCategoryError implements CreateCategoryState {
  const CreateCategoryError({required this.message});
  

 final  String message;

/// Create a copy of CreateCategoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateCategoryErrorCopyWith<CreateCategoryError> get copyWith => _$CreateCategoryErrorCopyWithImpl<CreateCategoryError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateCategoryError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CreateCategoryState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $CreateCategoryErrorCopyWith<$Res> implements $CreateCategoryStateCopyWith<$Res> {
  factory $CreateCategoryErrorCopyWith(CreateCategoryError value, $Res Function(CreateCategoryError) _then) = _$CreateCategoryErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$CreateCategoryErrorCopyWithImpl<$Res>
    implements $CreateCategoryErrorCopyWith<$Res> {
  _$CreateCategoryErrorCopyWithImpl(this._self, this._then);

  final CreateCategoryError _self;
  final $Res Function(CreateCategoryError) _then;

/// Create a copy of CreateCategoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(CreateCategoryError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
