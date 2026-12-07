import 'package:yalla_go_app/core/graph_ql/api_service.dart';
import 'package:yalla_go_app/core/graph_ql_queries/dashboard/dashboard_queries.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/data/models/'
    'categories_response_model.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/data/models/'
    'products_response_model.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/data/models/'
    'users_response_model.dart';

class DashboardDatasource {
  const DashboardDatasource(this._apiService);

  final ApiService _apiService;

  /// Fetch total number of products
  Future<ProductsResponse> numberOfProducts() async {
    final response = await _apiService.numberOfProducts(
      DashboardQueries().numberOfProducts(),
    );
    return response;
  }

  /// Fetch total number of categories
  Future<CategoriesResponse> numberOfCategories() async {
    final response = await _apiService.numberOfCategories(
      DashboardQueries().numberOfCategories(),
    );
    return response;
  }

  /// Fetch total number of users
  Future<UsersResponse> numberOfUsers() async {
    final response = await _apiService.numberOfUsers(
      DashboardQueries().numberOfUsers(),
    );
    return response;
  }
}
