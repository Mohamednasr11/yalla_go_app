import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/data/'
    'data_source/dashboard_datasource.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/data/models/'
    'categories_response_model.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/data/models/'
    'products_response_model.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/data/models/'
    'users_response_model.dart';

class DashboardRepo {
  const DashboardRepo(this._dashboardDatasource);

  final DashboardDatasource _dashboardDatasource;

  /// Get total products with error handling
  Future<ApiResult<ProductsResponse>> numberOfProducts() async {
    try {
      final response = await _dashboardDatasource.numberOfProducts();
      return ApiResult.success(response);
    } on Exception catch (_) {
      return const ApiResult.failure(AppKeys.error);
    }
  }

  /// Get total categories with error handling
  Future<ApiResult<CategoriesResponse>> numberOfCategories() async {
    try {
      final response = await _dashboardDatasource.numberOfCategories();
      return ApiResult.success(response);
    } on Exception catch (_) {
      return const ApiResult.failure(AppKeys.error);
    }
  }

  /// Get total users with error handling
  Future<ApiResult<UsersResponse>> numberOfUsers() async {
    try {
      final response = await _dashboardDatasource.numberOfUsers();
      return ApiResult.success(response);
    } on Exception catch (_) {
      return const ApiResult.failure(AppKeys.error);
    }
  }
}
