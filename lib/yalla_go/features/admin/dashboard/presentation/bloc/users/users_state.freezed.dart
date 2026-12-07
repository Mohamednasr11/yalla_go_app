// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'users_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UsersNumberState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UsersNumberState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UsersNumberState()';
}


}

/// @nodoc
class $UsersNumberStateCopyWith<$Res>  {
$UsersNumberStateCopyWith(UsersNumberState _, $Res Function(UsersNumberState) __);
}


/// Adds pattern-matching-related methods to [UsersNumberState].
extension UsersNumberStatePatterns on UsersNumberState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( UsersNumberLoadingState value)?  loading,TResult Function( UsersNumberSuccessState value)?  success,TResult Function( UsersNumberErrorState value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case UsersNumberLoadingState() when loading != null:
return loading(_that);case UsersNumberSuccessState() when success != null:
return success(_that);case UsersNumberErrorState() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( UsersNumberLoadingState value)  loading,required TResult Function( UsersNumberSuccessState value)  success,required TResult Function( UsersNumberErrorState value)  error,}){
final _that = this;
switch (_that) {
case UsersNumberLoadingState():
return loading(_that);case UsersNumberSuccessState():
return success(_that);case UsersNumberErrorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( UsersNumberLoadingState value)?  loading,TResult? Function( UsersNumberSuccessState value)?  success,TResult? Function( UsersNumberErrorState value)?  error,}){
final _that = this;
switch (_that) {
case UsersNumberLoadingState() when loading != null:
return loading(_that);case UsersNumberSuccessState() when success != null:
return success(_that);case UsersNumberErrorState() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( String usersCount)?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case UsersNumberLoadingState() when loading != null:
return loading();case UsersNumberSuccessState() when success != null:
return success(_that.usersCount);case UsersNumberErrorState() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( String usersCount)  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case UsersNumberLoadingState():
return loading();case UsersNumberSuccessState():
return success(_that.usersCount);case UsersNumberErrorState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( String usersCount)?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case UsersNumberLoadingState() when loading != null:
return loading();case UsersNumberSuccessState() when success != null:
return success(_that.usersCount);case UsersNumberErrorState() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class UsersNumberLoadingState implements UsersNumberState {
  const UsersNumberLoadingState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UsersNumberLoadingState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UsersNumberState.loading()';
}


}




/// @nodoc


class UsersNumberSuccessState implements UsersNumberState {
  const UsersNumberSuccessState({required this.usersCount});
  

 final  String usersCount;

/// Create a copy of UsersNumberState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsersNumberSuccessStateCopyWith<UsersNumberSuccessState> get copyWith => _$UsersNumberSuccessStateCopyWithImpl<UsersNumberSuccessState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UsersNumberSuccessState&&(identical(other.usersCount, usersCount) || other.usersCount == usersCount));
}


@override
int get hashCode => Object.hash(runtimeType,usersCount);

@override
String toString() {
  return 'UsersNumberState.success(usersCount: $usersCount)';
}


}

/// @nodoc
abstract mixin class $UsersNumberSuccessStateCopyWith<$Res> implements $UsersNumberStateCopyWith<$Res> {
  factory $UsersNumberSuccessStateCopyWith(UsersNumberSuccessState value, $Res Function(UsersNumberSuccessState) _then) = _$UsersNumberSuccessStateCopyWithImpl;
@useResult
$Res call({
 String usersCount
});




}
/// @nodoc
class _$UsersNumberSuccessStateCopyWithImpl<$Res>
    implements $UsersNumberSuccessStateCopyWith<$Res> {
  _$UsersNumberSuccessStateCopyWithImpl(this._self, this._then);

  final UsersNumberSuccessState _self;
  final $Res Function(UsersNumberSuccessState) _then;

/// Create a copy of UsersNumberState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? usersCount = null,}) {
  return _then(UsersNumberSuccessState(
usersCount: null == usersCount ? _self.usersCount : usersCount // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UsersNumberErrorState implements UsersNumberState {
  const UsersNumberErrorState({required this.message});
  

 final  String message;

/// Create a copy of UsersNumberState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsersNumberErrorStateCopyWith<UsersNumberErrorState> get copyWith => _$UsersNumberErrorStateCopyWithImpl<UsersNumberErrorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UsersNumberErrorState&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'UsersNumberState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $UsersNumberErrorStateCopyWith<$Res> implements $UsersNumberStateCopyWith<$Res> {
  factory $UsersNumberErrorStateCopyWith(UsersNumberErrorState value, $Res Function(UsersNumberErrorState) _then) = _$UsersNumberErrorStateCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$UsersNumberErrorStateCopyWithImpl<$Res>
    implements $UsersNumberErrorStateCopyWith<$Res> {
  _$UsersNumberErrorStateCopyWithImpl(this._self, this._then);

  final UsersNumberErrorState _self;
  final $Res Function(UsersNumberErrorState) _then;

/// Create a copy of UsersNumberState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(UsersNumberErrorState(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
