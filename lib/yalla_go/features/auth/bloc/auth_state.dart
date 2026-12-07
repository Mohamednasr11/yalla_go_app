import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  factory AuthState.initial() = InitialState;

  factory AuthState.loading() = LoadingState;

  factory AuthState.success({required String userRole}) = SuccessState;

  factory AuthState.error({required String error}) = ErrorState;

  // Google Sign In
  factory AuthState.googleSignInInitial() = GoogleSignInInitialState;

  factory AuthState.googleSignInLoading() = GoogleSignInLoadingState;

  factory AuthState.googleSignInSuccess({required String userRole}) =
      GoogleSignInSuccessState;

  factory AuthState.googleSignInError({required String error}) =
      GoogleSignInErrorState;
}
