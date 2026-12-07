import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/data/datasource/get_all_users_data_source.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/data/model/get_all_users_response.dart';

class GetAllUsersRepo {
  GetAllUsersRepo(this._allUsersDataSource);

  final GetAllUsersDataSource _allUsersDataSource;

  // Get All Users
  Future<ApiResult<GetAllUsersResponse>> getAllUsers() async {
    try {
      final response = await _allUsersDataSource.getAllUsers();
      return ApiResult.success(response);
    } on Exception catch (_) {
      return const ApiResult.failure(AppKeys.error);
    }
  }

  // Delete User
  Future<ApiResult<void>> deleteUser(String userId) async {
    try {
      final response = await _allUsersDataSource.deleteUser(userId);
      return ApiResult.success(response);
    } on Exception catch (_) {
      return const ApiResult.failure(AppKeys.error);
    }
  }
}
