import 'package:flutter/cupertino.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/'
    'datasource/products_datasource.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/'
    'models/create_product_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/'
    'models/get_all_products_response.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/'
    'models/update_product_request_body.dart';

class ProductsRepo {
  ProductsRepo(this._dataSource);

  final ProductsDataSource _dataSource;

  // Get All Products
  Future<ApiResult<GetAllProductsResponse>> getAllProducts({
    String? title,
    String? categoryId,
  }) async {
    try {
      final response = await _dataSource.getAllProducts(
        title: title,
        categoryId: categoryId,
      );
      return ApiResult.success(response);
    } on Exception catch (e) {
      debugPrint('Error getting all products: $e');
      return const ApiResult.failure(AppKeys.error);
    }
  }

  // Create Product
  Future<ApiResult<void>> createProduct({
    required CreateProductRequestBody body,
  }) async {
    try {
      final response = await _dataSource.createProduct(body: body);
      return ApiResult.success(response);
    } on Exception catch (e) {
      debugPrint('Error creating product : $e');
      return const ApiResult.failure(AppKeys.error);
    }
  }

  // Delete Product
  Future<ApiResult<void>> deleteProduct({required String productId}) async {
    try {
      final response = await _dataSource.deleteProduct(productId: productId);
      return ApiResult.success(response);
    } on Exception catch (e) {
      debugPrint('Error deleting product : $e');
      return const ApiResult.failure(AppKeys.error);
    }
  }

  // Update Product
  Future<ApiResult<void>> updateProduct({
    required UpdateProductRequestBody body,
  }) async {
    try {
      final response = await _dataSource.updateProduct(body: body);
      return ApiResult.success(response);
    } on Exception catch (e) {
      debugPrint('Error updating product : $e');
      return const ApiResult.failure(AppKeys.error);
    }
  }
}
