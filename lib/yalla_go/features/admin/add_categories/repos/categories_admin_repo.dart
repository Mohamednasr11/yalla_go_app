import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/'
    'datasource/categories_admin_datasource.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/'
    'models/create_categories_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/'
    'models/create_categories_response.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/'
    'models/get_all_categories.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/'
    'models/update_category_request_body.dart';

class CategoriesAdminRepo {
  const CategoriesAdminRepo(this._categoriesAdminDatasource);

  final CategoriesAdminDatasource _categoriesAdminDatasource;

  // Get All Categories
  Future<ApiResult<GetAllCategoriesResponse>> getAllCategories() async {
    try {
      final response = await _categoriesAdminDatasource.getAllCategoriesAdmin();
      return ApiResult.success(response);
    } on Exception catch (_) {
      return const ApiResult.failure(AppKeys.error);
    }
  }

  // Create Category
  Future<ApiResult<CreateCategoriesResponse>> createCategory({
    required CreateCategoriesRequestBody body,
  }) async {
    try {
      final response = await _categoriesAdminDatasource.createCategory(body);
      return ApiResult.success(response);
    } on Exception catch (_) {
      return const ApiResult.failure(AppKeys.error);
    }
  }

  // Delete Category
  Future<ApiResult<void>> deleteCategory({required String categoryId}) async {
    try {
      final response = await _categoriesAdminDatasource.deleteCategory(
        categoryId,
      );
      return ApiResult.success(response);
    } on Exception catch (_) {
      return const ApiResult.failure(AppKeys.error);
    }
  }

  // Update Category
  Future<ApiResult<void>> updateCategory({
    required UpdateCategoryRequestBody body,
  }) async {
    try {
      final response = await _categoriesAdminDatasource.updateCategory(body);
      return ApiResult.success(response);
    } on Exception catch (_) {
      return const ApiResult.failure(AppKeys.error);
    }
  }
}
