// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UpdateProductState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProductState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UpdateProductState()';
}


}

/// @nodoc
class $UpdateProductStateCopyWith<$Res>  {
$UpdateProductStateCopyWith(UpdateProductState _, $Res Function(UpdateProductState) __);
}


/// Adds pattern-matching-related methods to [UpdateProductState].
extension UpdateProductStatePatterns on UpdateProductState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _UpdateProductInitial value)?  initial,TResult Function( _UpdateProductLoading value)?  loading,TResult Function( _UpdateProductSuccess value)?  success,TResult Function( _UpdateProductError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateProductInitial() when initial != null:
return initial(_that);case _UpdateProductLoading() when loading != null:
return loading(_that);case _UpdateProductSuccess() when success != null:
return success(_that);case _UpdateProductError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _UpdateProductInitial value)  initial,required TResult Function( _UpdateProductLoading value)  loading,required TResult Function( _UpdateProductSuccess value)  success,required TResult Function( _UpdateProductError value)  error,}){
final _that = this;
switch (_that) {
case _UpdateProductInitial():
return initial(_that);case _UpdateProductLoading():
return loading(_that);case _UpdateProductSuccess():
return success(_that);case _UpdateProductError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _UpdateProductInitial value)?  initial,TResult? Function( _UpdateProductLoading value)?  loading,TResult? Function( _UpdateProductSuccess value)?  success,TResult? Function( _UpdateProductError value)?  error,}){
final _that = this;
switch (_that) {
case _UpdateProductInitial() when initial != null:
return initial(_that);case _UpdateProductLoading() when loading != null:
return loading(_that);case _UpdateProductSuccess() when success != null:
return success(_that);case _UpdateProductError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdateProductInitial() when initial != null:
return initial();case _UpdateProductLoading() when loading != null:
return loading();case _UpdateProductSuccess() when success != null:
return success();case _UpdateProductError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _UpdateProductInitial():
return initial();case _UpdateProductLoading():
return loading();case _UpdateProductSuccess():
return success();case _UpdateProductError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _UpdateProductInitial() when initial != null:
return initial();case _UpdateProductLoading() when loading != null:
return loading();case _UpdateProductSuccess() when success != null:
return success();case _UpdateProductError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _UpdateProductInitial implements UpdateProductState {
  const _UpdateProductInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProductInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UpdateProductState.initial()';
}


}




/// @nodoc


class _UpdateProductLoading implements UpdateProductState {
  const _UpdateProductLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProductLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UpdateProductState.loading()';
}


}




/// @nodoc


class _UpdateProductSuccess implements UpdateProductState {
  const _UpdateProductSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProductSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UpdateProductState.success()';
}


}




/// @nodoc


class _UpdateProductError implements UpdateProductState {
  const _UpdateProductError({required this.message});
  

 final  String message;

/// Create a copy of UpdateProductState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProductErrorCopyWith<_UpdateProductError> get copyWith => __$UpdateProductErrorCopyWithImpl<_UpdateProductError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProductError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'UpdateProductState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$UpdateProductErrorCopyWith<$Res> implements $UpdateProductStateCopyWith<$Res> {
  factory _$UpdateProductErrorCopyWith(_UpdateProductError value, $Res Function(_UpdateProductError) _then) = __$UpdateProductErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$UpdateProductErrorCopyWithImpl<$Res>
    implements _$UpdateProductErrorCopyWith<$Res> {
  __$UpdateProductErrorCopyWithImpl(this._self, this._then);

  final _UpdateProductError _self;
  final $Res Function(_UpdateProductError) _then;

/// Create a copy of UpdateProductState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_UpdateProductError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$UpdateProductEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProductEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UpdateProductEvent()';
}


}

/// @nodoc
class $UpdateProductEventCopyWith<$Res>  {
$UpdateProductEventCopyWith(UpdateProductEvent _, $Res Function(UpdateProductEvent) __);
}


/// Adds pattern-matching-related methods to [UpdateProductEvent].
extension UpdateProductEventPatterns on UpdateProductEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Started value)?  started,TResult Function( NewUpdateProductEvent value)?  updateProduct,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that);case NewUpdateProductEvent() when updateProduct != null:
return updateProduct(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Started value)  started,required TResult Function( NewUpdateProductEvent value)  updateProduct,}){
final _that = this;
switch (_that) {
case Started():
return started(_that);case NewUpdateProductEvent():
return updateProduct(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Started value)?  started,TResult? Function( NewUpdateProductEvent value)?  updateProduct,}){
final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that);case NewUpdateProductEvent() when updateProduct != null:
return updateProduct(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( UpdateProductRequestBody body)?  updateProduct,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Started() when started != null:
return started();case NewUpdateProductEvent() when updateProduct != null:
return updateProduct(_that.body);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( UpdateProductRequestBody body)  updateProduct,}) {final _that = this;
switch (_that) {
case Started():
return started();case NewUpdateProductEvent():
return updateProduct(_that.body);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( UpdateProductRequestBody body)?  updateProduct,}) {final _that = this;
switch (_that) {
case Started() when started != null:
return started();case NewUpdateProductEvent() when updateProduct != null:
return updateProduct(_that.body);case _:
  return null;

}
}

}

/// @nodoc


class Started implements UpdateProductEvent {
  const Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UpdateProductEvent.started()';
}


}




/// @nodoc


class NewUpdateProductEvent implements UpdateProductEvent {
  const NewUpdateProductEvent({required this.body});
  

 final  UpdateProductRequestBody body;

/// Create a copy of UpdateProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewUpdateProductEventCopyWith<NewUpdateProductEvent> get copyWith => _$NewUpdateProductEventCopyWithImpl<NewUpdateProductEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewUpdateProductEvent&&(identical(other.body, body) || other.body == body));
}


@override
int get hashCode => Object.hash(runtimeType,body);

@override
String toString() {
  return 'UpdateProductEvent.updateProduct(body: $body)';
}


}

/// @nodoc
abstract mixin class $NewUpdateProductEventCopyWith<$Res> implements $UpdateProductEventCopyWith<$Res> {
  factory $NewUpdateProductEventCopyWith(NewUpdateProductEvent value, $Res Function(NewUpdateProductEvent) _then) = _$NewUpdateProductEventCopyWithImpl;
@useResult
$Res call({
 UpdateProductRequestBody body
});




}
/// @nodoc
class _$NewUpdateProductEventCopyWithImpl<$Res>
    implements $NewUpdateProductEventCopyWith<$Res> {
  _$NewUpdateProductEventCopyWithImpl(this._self, this._then);

  final NewUpdateProductEvent _self;
  final $Res Function(NewUpdateProductEvent) _then;

/// Create a copy of UpdateProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? body = null,}) {
  return _then(NewUpdateProductEvent(
body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as UpdateProductRequestBody,
  ));
}


}

// dart format on
