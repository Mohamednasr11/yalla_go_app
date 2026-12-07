import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_event.freezed.dart';

@freezed
class AuthEvent with _$AuthEvent {
  factory AuthEvent.started() = Started;

  factory AuthEvent.login() = LoginEvent;
  factory AuthEvent.signUp({required String imageUrl}) = SignUpEvent;
  factory AuthEvent.googleSignIn() = GoogleSignInEvent;
  factory AuthEvent.googleSignInResult({required dynamic user}) =
      GoogleSignInResultEvent;
  factory AuthEvent.logout() = LogoutEvent;
  factory AuthEvent.checkSession() = CheckSessionEvent;
}
