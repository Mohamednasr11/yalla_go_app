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
mixin _$GetAllUsersEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetAllUsersEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GetAllUsersEvent()';
}


}

/// @nodoc
class $GetAllUsersEventCopyWith<$Res>  {
$GetAllUsersEventCopyWith(GetAllUsersEvent _, $Res Function(GetAllUsersEvent) __);
}


/// Adds pattern-matching-related methods to [GetAllUsersEvent].
extension GetAllUsersEventPatterns on GetAllUsersEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Started value)?  started,TResult Function( Search value)?  search,TResult Function( GetAllUserEvent value)?  getAllUsers,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that);case Search() when search != null:
return search(_that);case GetAllUserEvent() when getAllUsers != null:
return getAllUsers(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Started value)  started,required TResult Function( Search value)  search,required TResult Function( GetAllUserEvent value)  getAllUsers,}){
final _that = this;
switch (_that) {
case Started():
return started(_that);case Search():
return search(_that);case GetAllUserEvent():
return getAllUsers(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Started value)?  started,TResult? Function( Search value)?  search,TResult? Function( GetAllUserEvent value)?  getAllUsers,}){
final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that);case Search() when search != null:
return search(_that);case GetAllUserEvent() when getAllUsers != null:
return getAllUsers(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String userName)?  search,TResult Function()?  getAllUsers,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Started() when started != null:
return started();case Search() when search != null:
return search(_that.userName);case GetAllUserEvent() when getAllUsers != null:
return getAllUsers();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String userName)  search,required TResult Function()  getAllUsers,}) {final _that = this;
switch (_that) {
case Started():
return started();case Search():
return search(_that.userName);case GetAllUserEvent():
return getAllUsers();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String userName)?  search,TResult? Function()?  getAllUsers,}) {final _that = this;
switch (_that) {
case Started() when started != null:
return started();case Search() when search != null:
return search(_that.userName);case GetAllUserEvent() when getAllUsers != null:
return getAllUsers();case _:
  return null;

}
}

}

/// @nodoc


class Started implements GetAllUsersEvent {
  const Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GetAllUsersEvent.started()';
}


}




/// @nodoc


class Search implements GetAllUsersEvent {
  const Search({required this.userName});
  

 final  String userName;

/// Create a copy of GetAllUsersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchCopyWith<Search> get copyWith => _$SearchCopyWithImpl<Search>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Search&&(identical(other.userName, userName) || other.userName == userName));
}


@override
int get hashCode => Object.hash(runtimeType,userName);

@override
String toString() {
  return 'GetAllUsersEvent.search(userName: $userName)';
}


}

/// @nodoc
abstract mixin class $SearchCopyWith<$Res> implements $GetAllUsersEventCopyWith<$Res> {
  factory $SearchCopyWith(Search value, $Res Function(Search) _then) = _$SearchCopyWithImpl;
@useResult
$Res call({
 String userName
});




}
/// @nodoc
class _$SearchCopyWithImpl<$Res>
    implements $SearchCopyWith<$Res> {
  _$SearchCopyWithImpl(this._self, this._then);

  final Search _self;
  final $Res Function(Search) _then;

/// Create a copy of GetAllUsersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userName = null,}) {
  return _then(Search(
userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GetAllUserEvent implements GetAllUsersEvent {
  const GetAllUserEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetAllUserEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GetAllUsersEvent.getAllUsers()';
}


}




/// @nodoc
mixin _$GetAllUsersState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetAllUsersState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GetAllUsersState()';
}


}

/// @nodoc
class $GetAllUsersStateCopyWith<$Res>  {
$GetAllUsersStateCopyWith(GetAllUsersState _, $Res Function(GetAllUsersState) __);
}


/// Adds pattern-matching-related methods to [GetAllUsersState].
extension GetAllUsersStatePatterns on GetAllUsersState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Loading value)?  loading,TResult Function( Success value)?  success,TResult Function( EmptyState value)?  empty,TResult Function( SearchForUsers value)?  search,TResult Function( Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Loading() when loading != null:
return loading(_that);case Success() when success != null:
return success(_that);case EmptyState() when empty != null:
return empty(_that);case SearchForUsers() when search != null:
return search(_that);case Error() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Loading value)  loading,required TResult Function( Success value)  success,required TResult Function( EmptyState value)  empty,required TResult Function( SearchForUsers value)  search,required TResult Function( Error value)  error,}){
final _that = this;
switch (_that) {
case Loading():
return loading(_that);case Success():
return success(_that);case EmptyState():
return empty(_that);case SearchForUsers():
return search(_that);case Error():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Loading value)?  loading,TResult? Function( Success value)?  success,TResult? Function( EmptyState value)?  empty,TResult? Function( SearchForUsers value)?  search,TResult? Function( Error value)?  error,}){
final _that = this;
switch (_that) {
case Loading() when loading != null:
return loading(_that);case Success() when success != null:
return success(_that);case EmptyState() when empty != null:
return empty(_that);case SearchForUsers() when search != null:
return search(_that);case Error() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<GetAllUsersModel> usersList)?  success,TResult Function()?  empty,TResult Function( List<GetAllUsersModel> usersList)?  search,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Loading() when loading != null:
return loading();case Success() when success != null:
return success(_that.usersList);case EmptyState() when empty != null:
return empty();case SearchForUsers() when search != null:
return search(_that.usersList);case Error() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<GetAllUsersModel> usersList)  success,required TResult Function()  empty,required TResult Function( List<GetAllUsersModel> usersList)  search,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case Loading():
return loading();case Success():
return success(_that.usersList);case EmptyState():
return empty();case SearchForUsers():
return search(_that.usersList);case Error():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<GetAllUsersModel> usersList)?  success,TResult? Function()?  empty,TResult? Function( List<GetAllUsersModel> usersList)?  search,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case Loading() when loading != null:
return loading();case Success() when success != null:
return success(_that.usersList);case EmptyState() when empty != null:
return empty();case SearchForUsers() when search != null:
return search(_that.usersList);case Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class Loading implements GetAllUsersState {
  const Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GetAllUsersState.loading()';
}


}




/// @nodoc


class Success implements GetAllUsersState {
  const Success({required final  List<GetAllUsersModel> usersList}): _usersList = usersList;
  

 final  List<GetAllUsersModel> _usersList;
 List<GetAllUsersModel> get usersList {
  if (_usersList is EqualUnmodifiableListView) return _usersList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_usersList);
}


/// Create a copy of GetAllUsersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessCopyWith<Success> get copyWith => _$SuccessCopyWithImpl<Success>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Success&&const DeepCollectionEquality().equals(other._usersList, _usersList));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_usersList));

@override
String toString() {
  return 'GetAllUsersState.success(usersList: $usersList)';
}


}

/// @nodoc
abstract mixin class $SuccessCopyWith<$Res> implements $GetAllUsersStateCopyWith<$Res> {
  factory $SuccessCopyWith(Success value, $Res Function(Success) _then) = _$SuccessCopyWithImpl;
@useResult
$Res call({
 List<GetAllUsersModel> usersList
});




}
/// @nodoc
class _$SuccessCopyWithImpl<$Res>
    implements $SuccessCopyWith<$Res> {
  _$SuccessCopyWithImpl(this._self, this._then);

  final Success _self;
  final $Res Function(Success) _then;

/// Create a copy of GetAllUsersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? usersList = null,}) {
  return _then(Success(
usersList: null == usersList ? _self._usersList : usersList // ignore: cast_nullable_to_non_nullable
as List<GetAllUsersModel>,
  ));
}


}

/// @nodoc


class EmptyState implements GetAllUsersState {
  const EmptyState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmptyState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'GetAllUsersState.empty()';
}


}




/// @nodoc


class SearchForUsers implements GetAllUsersState {
  const SearchForUsers({required final  List<GetAllUsersModel> usersList}): _usersList = usersList;
  

 final  List<GetAllUsersModel> _usersList;
 List<GetAllUsersModel> get usersList {
  if (_usersList is EqualUnmodifiableListView) return _usersList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_usersList);
}


/// Create a copy of GetAllUsersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchForUsersCopyWith<SearchForUsers> get copyWith => _$SearchForUsersCopyWithImpl<SearchForUsers>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchForUsers&&const DeepCollectionEquality().equals(other._usersList, _usersList));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_usersList));

@override
String toString() {
  return 'GetAllUsersState.search(usersList: $usersList)';
}


}

/// @nodoc
abstract mixin class $SearchForUsersCopyWith<$Res> implements $GetAllUsersStateCopyWith<$Res> {
  factory $SearchForUsersCopyWith(SearchForUsers value, $Res Function(SearchForUsers) _then) = _$SearchForUsersCopyWithImpl;
@useResult
$Res call({
 List<GetAllUsersModel> usersList
});




}
/// @nodoc
class _$SearchForUsersCopyWithImpl<$Res>
    implements $SearchForUsersCopyWith<$Res> {
  _$SearchForUsersCopyWithImpl(this._self, this._then);

  final SearchForUsers _self;
  final $Res Function(SearchForUsers) _then;

/// Create a copy of GetAllUsersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? usersList = null,}) {
  return _then(SearchForUsers(
usersList: null == usersList ? _self._usersList : usersList // ignore: cast_nullable_to_non_nullable
as List<GetAllUsersModel>,
  ));
}


}

/// @nodoc


class Error implements GetAllUsersState {
  const Error({required this.message});
  

 final  String message;

/// Create a copy of GetAllUsersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCopyWith<Error> get copyWith => _$ErrorCopyWithImpl<Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'GetAllUsersState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<$Res> implements $GetAllUsersStateCopyWith<$Res> {
  factory $ErrorCopyWith(Error value, $Res Function(Error) _then) = _$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorCopyWithImpl<$Res>
    implements $ErrorCopyWith<$Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error _self;
  final $Res Function(Error) _then;

/// Create a copy of GetAllUsersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
