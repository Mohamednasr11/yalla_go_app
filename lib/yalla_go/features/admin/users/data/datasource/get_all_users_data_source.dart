import 'package:yalla_go_app/core/graph_ql/api_service.dart';
import 'package:yalla_go_app/core/graph_ql_queries/dashboard/admin_queries.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/data/model/get_all_users_response.dart';

class GetAllUsersDataSource {
  GetAllUsersDataSource(this._apiService);

  final ApiService _apiService;

  // Get All Users
  Future<GetAllUsersResponse> getAllUsers() async {
    try {
      final response = await _apiService.getAllUsers(
        AdminQueries().getAllUsers(),
      );
      return response;
    } on Exception catch (e) {
      throw Exception('Error in getting all users is $e');
    }
  }

  // Delete User
  Future<void> deleteUser(String userId) async {
    try {
      final response = await _apiService.deleteUser(
        AdminQueries().deleteUser(userId: userId),
      );
      return response;
    } on Exception catch (e) {
      throw Exception('Error in deleting user is $e');
    }
  }
}
