// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'users_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UsersNumberEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UsersNumberEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UsersNumberEvent()';
}


}

/// @nodoc
class $UsersNumberEventCopyWith<$Res>  {
$UsersNumberEventCopyWith(UsersNumberEvent _, $Res Function(UsersNumberEvent) __);
}


/// Adds pattern-matching-related methods to [UsersNumberEvent].
extension UsersNumberEventPatterns on UsersNumberEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( GetUsersNumberEvent value)?  getUsersNumber,TResult Function( RefreshUsersNumberEvent value)?  refreshUsersNumber,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case GetUsersNumberEvent() when getUsersNumber != null:
return getUsersNumber(_that);case RefreshUsersNumberEvent() when refreshUsersNumber != null:
return refreshUsersNumber(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( GetUsersNumberEvent value)  getUsersNumber,required TResult Function( RefreshUsersNumberEvent value)  refreshUsersNumber,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case GetUsersNumberEvent():
return getUsersNumber(_that);case RefreshUsersNumberEvent():
return refreshUsersNumber(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( GetUsersNumberEvent value)?  getUsersNumber,TResult? Function( RefreshUsersNumberEvent value)?  refreshUsersNumber,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case GetUsersNumberEvent() when getUsersNumber != null:
return getUsersNumber(_that);case RefreshUsersNumberEvent() when refreshUsersNumber != null:
return refreshUsersNumber(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  getUsersNumber,TResult Function()?  refreshUsersNumber,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case GetUsersNumberEvent() when getUsersNumber != null:
return getUsersNumber();case RefreshUsersNumberEvent() when refreshUsersNumber != null:
return refreshUsersNumber();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  getUsersNumber,required TResult Function()  refreshUsersNumber,}) {final _that = this;
switch (_that) {
case _Started():
return started();case GetUsersNumberEvent():
return getUsersNumber();case RefreshUsersNumberEvent():
return refreshUsersNumber();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  getUsersNumber,TResult? Function()?  refreshUsersNumber,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case GetUsersNumberEvent() when getUsersNumber != null:
return getUsersNumber();case RefreshUsersNumberEvent() when refreshUsersNumber != null:
return refreshUsersNumber();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements UsersNumberEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UsersNumberEvent.started()';
}


}




/// @nodoc


class GetUsersNumberEvent implements UsersNumberEvent {
  const GetUsersNumberEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetUsersNumberEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UsersNumberEvent.getUsersNumber()';
}


}




/// @nodoc


class RefreshUsersNumberEvent implements UsersNumberEvent {
  const RefreshUsersNumberEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshUsersNumberEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UsersNumberEvent.refreshUsersNumber()';
}


}




// dart format on
