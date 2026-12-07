import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/core/service/shared_pref/prefs_keys.dart';
import 'package:yalla_go_app/core/service/shared_pref/shared_pref.dart';
import 'package:yalla_go_app/core/utils/app_logout.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/presentation/NotificationsBloc/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/auth/bloc/auth_event.dart';
import 'package:yalla_go_app/yalla_go/features/auth/bloc/auth_state.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/data_source/google_auth_service.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/models/login_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/models/sign_up_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/models/user_role_response.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/repos/auth_repo.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/presentation/bloc/favourites_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/presentation/bloc/favourites_event.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/bloc/home_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/bloc/home_event.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/bloc/profile_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/bloc/profile_event.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this.authRepo, {GoogleAuthService? googleAuthService})
      : _googleAuthService = googleAuthService ?? GoogleAuthService(),
        super(InitialState()) {
    on<LoginEvent>(_login);
    on<SignUpEvent>(_signUp);
    on<LogoutEvent>(_logout);
    on<GoogleSignInEvent>(_googleSignIn);
  }

  final AuthRepo authRepo;
  final GoogleAuthService _googleAuthService;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    nameController.dispose();
    return super.close();
  }

  // Google Sign In (Native Mobile Only)
  FutureOr<void> _googleSignIn(
    GoogleSignInEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthState.googleSignInLoading());

    final result = await _googleAuthService.authenticate();

    if (result == null) {
      emit(AuthState.googleSignInInitial());
      return;
    }

    // Extraction of profile data directly from Google
    // for immediate local session
    final name = result.displayName ?? '';
    final email = result.email;
    final avatar = result.photoUrl ?? '';

    // Save user data to SharedPref
    await SharedPref().setString(PrefKeys.userName, name);
    await SharedPref().setString(PrefKeys.userEmail, email);
    await SharedPref().setString(PrefKeys.userAvatar, avatar);
    await SharedPref().setString(PrefKeys.userRole, 'customer');
    await SharedPref().setString(PrefKeys.accessToken, 'google_mock_token');

    // Trigger global data loads for the newly logged in user
    sl<ProfileBloc>().add(const ProfileEvent.loadProfile());
    sl<NotificationsBloc>().add(const NotifGetAll());
    sl<FavouritesBloc>().add(const FavouritesEvent.loadFavourites());
    sl<HomeBloc>().add(const HomeEvent.fetchHomeData());

    emit(AuthState.googleSignInSuccess(userRole: 'customer'));
  }

  // Helper to handle successful login and user data fetching
  Future<void> _handleLoginSuccess(
    String token,
    Emitter<AuthState> emit, {
    bool isGoogle = false,
  }) async {
    // Save token in shared pref
    await SharedPref().setString(PrefKeys.accessToken, token);

    // Get user role
    final userResult = await authRepo.userRole(token);

    await userResult.when(
      success: (UserRoleResponse userData) async {
        // Save user details
        await SharedPref().setInt(PrefKeys.userId, userData.userId ?? 0);
        await SharedPref().setString(
          PrefKeys.userRole,
          userData.userRole ?? '',
        );
        await SharedPref()
            .setString(PrefKeys.userName, userData.userName ?? '');
        await SharedPref()
            .setString(PrefKeys.userEmail, userData.userEmail ?? '');
        await SharedPref()
            .setString(PrefKeys.userAvatar, userData.userAvatar ?? '');

        // Trigger global data loads for the newly logged in user
        sl<ProfileBloc>().add(const ProfileEvent.loadProfile());
        sl<NotificationsBloc>().add(const NotifGetAll());
        sl<FavouritesBloc>().add(const FavouritesEvent.loadFavourites());
        sl<HomeBloc>().add(const HomeEvent.fetchHomeData());

        if (isGoogle) {
          emit(
            AuthState.googleSignInSuccess(userRole: userData.userRole ?? ''),
          );
        } else {
          emit(AuthState.success(userRole: userData.userRole ?? ''));
        }
      },
      failure: (String errorMessage) async {
        if (isGoogle) {
          emit(AuthState.googleSignInError(error: errorMessage));
        } else {
          emit(AuthState.error(error: errorMessage));
        }
      },
    );
  }

  // Logout
  FutureOr<void> _logout(LogoutEvent event, Emitter<AuthState> emit) async {
    await AppLogout().logout();
    emit(AuthState.initial());
  }

  // Login
  FutureOr<void> _login(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthState.loading());

    final result = await authRepo.login(
      LoginRequestBody(
        email: emailController.text.trim(),
        password: passwordController.text,
      ),
    );

    await result.when(
      success: (loginData) async {
        final token = loginData.data.login.accessToken ?? '';
        await _handleLoginSuccess(token, emit);
      },
      failure: (errorMessage) async {
        emit(AuthState.error(error: errorMessage));
      },
    );
  }

  /// Sign Up and login to take user token

  Future<void> _signUp(SignUpEvent event, Emitter<AuthState> emit) async {
    emit(AuthState.loading());
    final result = await authRepo.signUp(
      SignUpRequestBody(
        email: emailController.text.trim(),
        password: passwordController.text,
        name: nameController.text,
        avatar: event.imageUrl,
      ),
    );
    await result.when(
      success: (signUpData) async {
        // Trigger home data load after sign up success
        sl<HomeBloc>().add(const HomeEvent.fetchHomeData());
        emit(AuthState.success(userRole: 'customer'));
      },
      failure: (errorMessage) async {
        emit(AuthState.error(error: errorMessage));
      },
    );
  }
}
