import 'package:yalla_go_app/core/graph_ql/api_service.dart';
import 'package:yalla_go_app/core/graph_ql_queries/dashboard/admin_queries.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/'
    'models/create_categories_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/'
    'models/create_categories_response.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/'
    'models/get_all_categories.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/'
    'models/update_category_request_body.dart';

class CategoriesAdminDatasource {
  const CategoriesAdminDatasource(this._apiService);

  final ApiService _apiService;

  // Get All Categories Admin
  Future<GetAllCategoriesResponse> getAllCategoriesAdmin() async {
    try {
      final response = await _apiService.getAllCategories(
        AdminQueries().getAllCategories(),
      );
      return response;
    } on Exception catch (e) {
      throw Exception(e.toString());
    }
  }

  // Create Category
  Future<CreateCategoriesResponse> createCategory(
    CreateCategoriesRequestBody body,
  ) async {
    try {
      final response = await _apiService.createCategory(
        AdminQueries().createCategory(body: body),
      );
      return response;
    } on Exception catch (e) {
      throw Exception('Error is $e');
    }
  }

  // Delete Category
  Future<void> deleteCategory(String categoryId) async {
    try {
      final response = await _apiService.deleteCategory(
        AdminQueries().deleteCategory(categoryId: categoryId),
      );
      return response;
    } on Exception catch (e) {
      throw Exception('Error is $e');
    }
  }

  // Update Category
  Future<void> updateCategory(UpdateCategoryRequestBody body) async {
    try {
      final response =await _apiService.updateCategory(
        AdminQueries().updateCategory(body: body),
      );
      return response;
    } on Exception catch (e) {
      throw Exception('Error is $e');
    }
  }
}
