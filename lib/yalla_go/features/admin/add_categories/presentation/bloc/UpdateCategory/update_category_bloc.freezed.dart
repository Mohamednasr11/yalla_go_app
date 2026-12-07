// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_category_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UpdateCategoryEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateCategoryEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UpdateCategoryEvent()';
}


}

/// @nodoc
class $UpdateCategoryEventCopyWith<$Res>  {
$UpdateCategoryEventCopyWith(UpdateCategoryEvent _, $Res Function(UpdateCategoryEvent) __);
}


/// Adds pattern-matching-related methods to [UpdateCategoryEvent].
extension UpdateCategoryEventPatterns on UpdateCategoryEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Started value)?  started,TResult Function( NewUpdateCategoryEvent value)?  updateCategory,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that);case NewUpdateCategoryEvent() when updateCategory != null:
return updateCategory(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Started value)  started,required TResult Function( NewUpdateCategoryEvent value)  updateCategory,}){
final _that = this;
switch (_that) {
case Started():
return started(_that);case NewUpdateCategoryEvent():
return updateCategory(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Started value)?  started,TResult? Function( NewUpdateCategoryEvent value)?  updateCategory,}){
final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that);case NewUpdateCategoryEvent() when updateCategory != null:
return updateCategory(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( UpdateCategoryRequestBody body)?  updateCategory,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Started() when started != null:
return started();case NewUpdateCategoryEvent() when updateCategory != null:
return updateCategory(_that.body);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( UpdateCategoryRequestBody body)  updateCategory,}) {final _that = this;
switch (_that) {
case Started():
return started();case NewUpdateCategoryEvent():
return updateCategory(_that.body);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( UpdateCategoryRequestBody body)?  updateCategory,}) {final _that = this;
switch (_that) {
case Started() when started != null:
return started();case NewUpdateCategoryEvent() when updateCategory != null:
return updateCategory(_that.body);case _:
  return null;

}
}

}

/// @nodoc


class Started implements UpdateCategoryEvent {
  const Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UpdateCategoryEvent.started()';
}


}




/// @nodoc


class NewUpdateCategoryEvent implements UpdateCategoryEvent {
  const NewUpdateCategoryEvent({required this.body});
  

 final  UpdateCategoryRequestBody body;

/// Create a copy of UpdateCategoryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewUpdateCategoryEventCopyWith<NewUpdateCategoryEvent> get copyWith => _$NewUpdateCategoryEventCopyWithImpl<NewUpdateCategoryEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewUpdateCategoryEvent&&(identical(other.body, body) || other.body == body));
}


@override
int get hashCode => Object.hash(runtimeType,body);

@override
String toString() {
  return 'UpdateCategoryEvent.updateCategory(body: $body)';
}


}

/// @nodoc
abstract mixin class $NewUpdateCategoryEventCopyWith<$Res> implements $UpdateCategoryEventCopyWith<$Res> {
  factory $NewUpdateCategoryEventCopyWith(NewUpdateCategoryEvent value, $Res Function(NewUpdateCategoryEvent) _then) = _$NewUpdateCategoryEventCopyWithImpl;
@useResult
$Res call({
 UpdateCategoryRequestBody body
});




}
/// @nodoc
class _$NewUpdateCategoryEventCopyWithImpl<$Res>
    implements $NewUpdateCategoryEventCopyWith<$Res> {
  _$NewUpdateCategoryEventCopyWithImpl(this._self, this._then);

  final NewUpdateCategoryEvent _self;
  final $Res Function(NewUpdateCategoryEvent) _then;

/// Create a copy of UpdateCategoryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? body = null,}) {
  return _then(NewUpdateCategoryEvent(
body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as UpdateCategoryRequestBody,
  ));
}


}

/// @nodoc
mixin _$UpdateCategoryState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateCategoryState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UpdateCategoryState()';
}


}

/// @nodoc
class $UpdateCategoryStateCopyWith<$Res>  {
$UpdateCategoryStateCopyWith(UpdateCategoryState _, $Res Function(UpdateCategoryState) __);
}


/// Adds pattern-matching-related methods to [UpdateCategoryState].
extension UpdateCategoryStatePatterns on UpdateCategoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _UpdateCategoryInitial value)?  initial,TResult Function( _UpdateCategoryLoading value)?  loading,TResult Function( _UpdateCategorySuccess value)?  success,TResult Function( _UpdateCategoryError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateCategoryInitial() when initial != null:
return initial(_that);case _UpdateCategoryLoading() when loading != null:
return loading(_that);case _UpdateCategorySuccess() when success != null:
return success(_that);case _UpdateCategoryError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _UpdateCategoryInitial value)  initial,required TResult Function( _UpdateCategoryLoading value)  loading,required TResult Function( _UpdateCategorySuccess value)  success,required TResult Function( _UpdateCategoryError value)  error,}){
final _that = this;
switch (_that) {
case _UpdateCategoryInitial():
return initial(_that);case _UpdateCategoryLoading():
return loading(_that);case _UpdateCategorySuccess():
return success(_that);case _UpdateCategoryError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _UpdateCategoryInitial value)?  initial,TResult? Function( _UpdateCategoryLoading value)?  loading,TResult? Function( _UpdateCategorySuccess value)?  success,TResult? Function( _UpdateCategoryError value)?  error,}){
final _that = this;
switch (_that) {
case _UpdateCategoryInitial() when initial != null:
return initial(_that);case _UpdateCategoryLoading() when loading != null:
return loading(_that);case _UpdateCategorySuccess() when success != null:
return success(_that);case _UpdateCategoryError() when error != null:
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
case _UpdateCategoryInitial() when initial != null:
return initial();case _UpdateCategoryLoading() when loading != null:
return loading();case _UpdateCategorySuccess() when success != null:
return success();case _UpdateCategoryError() when error != null:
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
case _UpdateCategoryInitial():
return initial();case _UpdateCategoryLoading():
return loading();case _UpdateCategorySuccess():
return success();case _UpdateCategoryError():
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
case _UpdateCategoryInitial() when initial != null:
return initial();case _UpdateCategoryLoading() when loading != null:
return loading();case _UpdateCategorySuccess() when success != null:
return success();case _UpdateCategoryError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _UpdateCategoryInitial implements UpdateCategoryState {
  const _UpdateCategoryInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateCategoryInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UpdateCategoryState.initial()';
}


}




/// @nodoc


class _UpdateCategoryLoading implements UpdateCategoryState {
  const _UpdateCategoryLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateCategoryLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UpdateCategoryState.loading()';
}


}




/// @nodoc


class _UpdateCategorySuccess implements UpdateCategoryState {
  const _UpdateCategorySuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateCategorySuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UpdateCategoryState.success()';
}


}




/// @nodoc


class _UpdateCategoryError implements UpdateCategoryState {
  const _UpdateCategoryError({required this.message});
  

 final  String message;

/// Create a copy of UpdateCategoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateCategoryErrorCopyWith<_UpdateCategoryError> get copyWith => __$UpdateCategoryErrorCopyWithImpl<_UpdateCategoryError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateCategoryError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'UpdateCategoryState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$UpdateCategoryErrorCopyWith<$Res> implements $UpdateCategoryStateCopyWith<$Res> {
  factory _$UpdateCategoryErrorCopyWith(_UpdateCategoryError value, $Res Function(_UpdateCategoryError) _then) = __$UpdateCategoryErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$UpdateCategoryErrorCopyWithImpl<$Res>
    implements _$UpdateCategoryErrorCopyWith<$Res> {
  __$UpdateCategoryErrorCopyWithImpl(this._self, this._then);

  final _UpdateCategoryError _self;
  final $Res Function(_UpdateCategoryError) _then;

/// Create a copy of UpdateCategoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_UpdateCategoryError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
