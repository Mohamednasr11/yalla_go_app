import 'package:yalla_go_app/core/graph_ql/api_service.dart';
import 'package:yalla_go_app/core/graph_ql_queries/dashboard/admin_queries.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/'
    'models/create_product_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/'
    'models/get_all_products_response.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/'
    'models/update_product_request_body.dart';

class ProductsDataSource {
  ProductsDataSource(this._apiService);

  final ApiService _apiService;

  // Get All Products
  Future<GetAllProductsResponse> getAllProducts({
    String? title,
    String? categoryId,
  }) async {
    try {
      final response = await _apiService.getAllProducts(
        AdminQueries.instance.getAllProducts(
          title: title,
          categoryId: categoryId,
        ),
      );
      return response;
    } on Exception catch (e) {
      throw Exception('Error getting all products :$e ');
    }
  }

  // Create Product
  Future<void> createProduct({required CreateProductRequestBody body}) async {
    try {
      final response = await _apiService.createProduct(
        AdminQueries.instance.createProduct(body: body),
      );
      return response;
    } on Exception catch (e) {
      throw Exception('Error creating product :$e ');
    }
  }

  // Delete Product
  Future<void> deleteProduct({required String productId}) async {
    try {
      final response = await _apiService.deleteProduct(
        AdminQueries.instance.deleteProduct(categoryId: productId),
      );
      return response;
    } on Exception catch (e) {
      throw Exception('Error deleting product :$e ');
    }
  }

  // Update Product
  Future<void> updateProduct({required UpdateProductRequestBody body}) async {
    try {
      final response = await _apiService.updateProduct(
        AdminQueries.instance.updateProduct(body: body),
      );
      return response;
    } on Exception catch (e) {
      throw Exception('Error updating product :$e ');
    }
  }
}
