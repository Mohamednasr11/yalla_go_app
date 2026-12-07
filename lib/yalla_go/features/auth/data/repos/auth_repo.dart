import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/data_source/auth_data_source.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/models/login_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/models/login_response.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/models/sign_up_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/models/sign_up_response.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/models/user_role_response.dart';

class AuthRepo {
  AuthRepo(this._authDataSource);

  final AuthDataSource _authDataSource;

  // Login
  Future<ApiResult<LoginResponse>> login(LoginRequestBody body) async {
    try {
      final response = await _authDataSource.login(body: body);
      return ApiResult.success(response);
    } on Exception catch (_) {
      return const ApiResult.failure(AppKeys.loggedError);
    }
  }

  // Google Login
  Future<ApiResult<LoginResponse>> googleLogin(String idToken) async {
    try {
      final response = await _authDataSource.googleLogin(idToken: idToken);
      return ApiResult.success(response);
    } on Exception catch (_) {
      return const ApiResult.failure(AppKeys.loggedError);
    }
  }

  // Sign Up
  Future<ApiResult<SignUpResponse>> signUp(SignUpRequestBody body) async {
    try {
      final response = await _authDataSource.signUp(body: body);
      return ApiResult.success(response);
    } on Exception catch (_) {
      return const ApiResult.failure(AppKeys.signUpError);
    }
  }
  // UserRole
  Future<ApiResult<UserRoleResponse>> userRole(String token) async {
    try {
      final response = await _authDataSource.userRole(token);
      return ApiResult.success(response);
    } on Exception catch (_) {
      return const ApiResult.failure(AppKeys.loggedError);
    }
  }
}
