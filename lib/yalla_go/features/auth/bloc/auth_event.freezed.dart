// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent()';
}


}

/// @nodoc
class $AuthEventCopyWith<$Res>  {
$AuthEventCopyWith(AuthEvent _, $Res Function(AuthEvent) __);
}


/// Adds pattern-matching-related methods to [AuthEvent].
extension AuthEventPatterns on AuthEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Started value)?  started,TResult Function( LoginEvent value)?  login,TResult Function( SignUpEvent value)?  signUp,TResult Function( GoogleSignInEvent value)?  googleSignIn,TResult Function( GoogleSignInResultEvent value)?  googleSignInResult,TResult Function( LogoutEvent value)?  logout,TResult Function( CheckSessionEvent value)?  checkSession,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that);case LoginEvent() when login != null:
return login(_that);case SignUpEvent() when signUp != null:
return signUp(_that);case GoogleSignInEvent() when googleSignIn != null:
return googleSignIn(_that);case GoogleSignInResultEvent() when googleSignInResult != null:
return googleSignInResult(_that);case LogoutEvent() when logout != null:
return logout(_that);case CheckSessionEvent() when checkSession != null:
return checkSession(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Started value)  started,required TResult Function( LoginEvent value)  login,required TResult Function( SignUpEvent value)  signUp,required TResult Function( GoogleSignInEvent value)  googleSignIn,required TResult Function( GoogleSignInResultEvent value)  googleSignInResult,required TResult Function( LogoutEvent value)  logout,required TResult Function( CheckSessionEvent value)  checkSession,}){
final _that = this;
switch (_that) {
case Started():
return started(_that);case LoginEvent():
return login(_that);case SignUpEvent():
return signUp(_that);case GoogleSignInEvent():
return googleSignIn(_that);case GoogleSignInResultEvent():
return googleSignInResult(_that);case LogoutEvent():
return logout(_that);case CheckSessionEvent():
return checkSession(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Started value)?  started,TResult? Function( LoginEvent value)?  login,TResult? Function( SignUpEvent value)?  signUp,TResult? Function( GoogleSignInEvent value)?  googleSignIn,TResult? Function( GoogleSignInResultEvent value)?  googleSignInResult,TResult? Function( LogoutEvent value)?  logout,TResult? Function( CheckSessionEvent value)?  checkSession,}){
final _that = this;
switch (_that) {
case Started() when started != null:
return started(_that);case LoginEvent() when login != null:
return login(_that);case SignUpEvent() when signUp != null:
return signUp(_that);case GoogleSignInEvent() when googleSignIn != null:
return googleSignIn(_that);case GoogleSignInResultEvent() when googleSignInResult != null:
return googleSignInResult(_that);case LogoutEvent() when logout != null:
return logout(_that);case CheckSessionEvent() when checkSession != null:
return checkSession(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  login,TResult Function( String imageUrl)?  signUp,TResult Function()?  googleSignIn,TResult Function( dynamic user)?  googleSignInResult,TResult Function()?  logout,TResult Function()?  checkSession,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Started() when started != null:
return started();case LoginEvent() when login != null:
return login();case SignUpEvent() when signUp != null:
return signUp(_that.imageUrl);case GoogleSignInEvent() when googleSignIn != null:
return googleSignIn();case GoogleSignInResultEvent() when googleSignInResult != null:
return googleSignInResult(_that.user);case LogoutEvent() when logout != null:
return logout();case CheckSessionEvent() when checkSession != null:
return checkSession();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  login,required TResult Function( String imageUrl)  signUp,required TResult Function()  googleSignIn,required TResult Function( dynamic user)  googleSignInResult,required TResult Function()  logout,required TResult Function()  checkSession,}) {final _that = this;
switch (_that) {
case Started():
return started();case LoginEvent():
return login();case SignUpEvent():
return signUp(_that.imageUrl);case GoogleSignInEvent():
return googleSignIn();case GoogleSignInResultEvent():
return googleSignInResult(_that.user);case LogoutEvent():
return logout();case CheckSessionEvent():
return checkSession();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  login,TResult? Function( String imageUrl)?  signUp,TResult? Function()?  googleSignIn,TResult? Function( dynamic user)?  googleSignInResult,TResult? Function()?  logout,TResult? Function()?  checkSession,}) {final _that = this;
switch (_that) {
case Started() when started != null:
return started();case LoginEvent() when login != null:
return login();case SignUpEvent() when signUp != null:
return signUp(_that.imageUrl);case GoogleSignInEvent() when googleSignIn != null:
return googleSignIn();case GoogleSignInResultEvent() when googleSignInResult != null:
return googleSignInResult(_that.user);case LogoutEvent() when logout != null:
return logout();case CheckSessionEvent() when checkSession != null:
return checkSession();case _:
  return null;

}
}

}

/// @nodoc


class Started implements AuthEvent {
   Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.started()';
}


}




/// @nodoc


class LoginEvent implements AuthEvent {
   LoginEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.login()';
}


}




/// @nodoc


class SignUpEvent implements AuthEvent {
   SignUpEvent({required this.imageUrl});
  

 final  String imageUrl;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpEventCopyWith<SignUpEvent> get copyWith => _$SignUpEventCopyWithImpl<SignUpEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUpEvent&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl));
}


@override
int get hashCode => Object.hash(runtimeType,imageUrl);

@override
String toString() {
  return 'AuthEvent.signUp(imageUrl: $imageUrl)';
}


}

/// @nodoc
abstract mixin class $SignUpEventCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $SignUpEventCopyWith(SignUpEvent value, $Res Function(SignUpEvent) _then) = _$SignUpEventCopyWithImpl;
@useResult
$Res call({
 String imageUrl
});




}
/// @nodoc
class _$SignUpEventCopyWithImpl<$Res>
    implements $SignUpEventCopyWith<$Res> {
  _$SignUpEventCopyWithImpl(this._self, this._then);

  final SignUpEvent _self;
  final $Res Function(SignUpEvent) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? imageUrl = null,}) {
  return _then(SignUpEvent(
imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class GoogleSignInEvent implements AuthEvent {
   GoogleSignInEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoogleSignInEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.googleSignIn()';
}


}




/// @nodoc


class GoogleSignInResultEvent implements AuthEvent {
   GoogleSignInResultEvent({required this.user});
  

 final  dynamic user;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoogleSignInResultEventCopyWith<GoogleSignInResultEvent> get copyWith => _$GoogleSignInResultEventCopyWithImpl<GoogleSignInResultEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoogleSignInResultEvent&&const DeepCollectionEquality().equals(other.user, user));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(user));

@override
String toString() {
  return 'AuthEvent.googleSignInResult(user: $user)';
}


}

/// @nodoc
abstract mixin class $GoogleSignInResultEventCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $GoogleSignInResultEventCopyWith(GoogleSignInResultEvent value, $Res Function(GoogleSignInResultEvent) _then) = _$GoogleSignInResultEventCopyWithImpl;
@useResult
$Res call({
 dynamic user
});




}
/// @nodoc
class _$GoogleSignInResultEventCopyWithImpl<$Res>
    implements $GoogleSignInResultEventCopyWith<$Res> {
  _$GoogleSignInResultEventCopyWithImpl(this._self, this._then);

  final GoogleSignInResultEvent _self;
  final $Res Function(GoogleSignInResultEvent) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = freezed,}) {
  return _then(GoogleSignInResultEvent(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as dynamic,
  ));
}


}

/// @nodoc


class LogoutEvent implements AuthEvent {
   LogoutEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogoutEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.logout()';
}


}




/// @nodoc


class CheckSessionEvent implements AuthEvent {
   CheckSessionEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckSessionEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.checkSession()';
}


}




// dart format on
