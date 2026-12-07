import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:yalla_go_app/core/graph_ql/api_constants.dart';
import 'package:yalla_go_app/core/service/shared_pref/prefs_keys.dart';
import 'package:yalla_go_app/core/service/shared_pref/shared_pref.dart';
import 'package:yalla_go_app/core/upload_image/model/upload_image_response.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/models/create_categories_response.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/models/get_all_categories.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/models/get_all_products_response.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/data/models/categories_response_model.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/data/models/products_response_model.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/data/models/users_response_model.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/data/model/get_all_users_response.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/models/login_response.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/models/sign_up_response.dart';
import 'package:yalla_go_app/yalla_go/features/auth/data/models/user_role_response.dart';

abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _DummyJsonApiService;

  Future<LoginResponse> login(Map<String, dynamic> mutation);
  Future<SignUpResponse> signUp(Map<String, dynamic> mutation);
  Future<UserRoleResponse> userRole();
  Future<UploadImageResponse> uploadImage(MultipartFile file);
  Future<ProductsResponse> numberOfProducts(Map<String, dynamic> query);
  Future<CategoriesResponse> numberOfCategories(Map<String, dynamic> query);
  Future<UsersResponse> numberOfUsers(Map<String, dynamic> query);
  Future<GetAllCategoriesResponse> getAllCategories(
    Map<String, dynamic> query,
  );
  Future<CreateCategoriesResponse> createCategory(
    Map<String, dynamic> mutation,
  );
  Future<GetAllProductsResponse> getAllProducts(Map<String, dynamic> query);
  Future<void> deleteCategory(Map<String, dynamic> mutation);
  Future<void> updateCategory(Map<String, dynamic> mutation);
  Future<void> createProduct(Map<String, dynamic> mutation);
  Future<void> deleteProduct(Map<String, dynamic> mutation);
  Future<void> updateProduct(Map<String, dynamic> mutation);
  Future<GetAllUsersResponse> getAllUsers(Map<String, dynamic> query);
  Future<void> deleteUser(Map<String, dynamic> query);
}

class _DummyJsonApiService implements ApiService {
  _DummyJsonApiService(this._dio, {String? baseUrl})
      : _baseUrl = baseUrl ?? ApiConstants.baseUrl;

  final Dio _dio;
  final String _baseUrl;

  @override
  Future<LoginResponse> login(Map<String, dynamic> mutation) async {
    final variables = mutation['variables'] as Map<String, dynamic>? ?? {};
    final email = variables['email']?.toString().trim() ?? '';

    var username = email.contains('@') ? email.split('@').first : email;
    if (username.isEmpty) username = 'emilys';

    // Save inputted email in SharedPref for role detection
    if (email.isNotEmpty) {
      await SharedPref().setString(PrefKeys.userEmail, email);
    }

    // Try authenticating against DummyJSON with test user or fallback
    final authUser = (username == 'emilys' || username == 'kminchelle')
        ? username
        : 'emilys';

    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$_baseUrl/auth/login',
        data: {
          'username': authUser,
          'password': 'emilyspassword',
          'expiresInMins': 60,
        },
      );
      final data = response.data ?? {};
      final token = data['accessToken']?.toString() ??
          data['token']?.toString() ??
          'dummyjson_token';
      return LoginResponse.fromJson({
        'data': {
          'login': {
            'access_token': token,
            'refresh_token': token,
          },
        },
      });
    } on Exception catch (e) {
      debugPrint('Login exception, using dummyjson fallback token: $e');
      return LoginResponse.fromJson({
        'data': {
          'login': {
            'access_token': 'dummyjson_fallback_token',
            'refresh_token': 'dummyjson_fallback_token',
          },
        },
      });
    }
  }

  @override
  Future<SignUpResponse> signUp(Map<String, dynamic> mutation) async {
    final variables = mutation['variables'] as Map<String, dynamic>? ?? {};
    final email = variables['email']?.toString() ?? 'user@dummyjson.com';
    final name = variables['name']?.toString() ?? 'New User';

    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$_baseUrl/users/add',
        data: {
          'firstName': name,
          'email': email,
        },
      );
      final id = response.data?['id']?.toString() ?? '101';
      return SignUpResponse.fromJson({
        'data': {
          'addUser': {
            'id': id,
            'email': email,
          },
        },
      });
    } on Exception catch (_) {
      return SignUpResponse.fromJson({
        'data': {
          'addUser': {
            'id': '101',
            'email': email,
          },
        },
      });
    }
  }

  @override
  Future<UserRoleResponse> userRole() async {
    final savedEmail = SharedPref().getString(PrefKeys.userEmail) ?? '';
    final isSavedAdmin = savedEmail.toLowerCase().contains('admin');

    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '$_baseUrl/auth/me',
      );
      final data = response.data ?? {};
      final email = data['email']?.toString() ?? savedEmail;
      final role = (isSavedAdmin || email.contains('admin'))
          ? 'admin'
          : 'customer';

      return UserRoleResponse.fromJson({
        'role': role,
        'id': data['id'] as int? ?? 1,
        'name': savedEmail.isNotEmpty
            ? savedEmail.split('@').first
            : '${data['firstName'] ?? ''} ${data['lastName'] ?? ''}'.trim(),
        'email': savedEmail.isNotEmpty ? savedEmail : email,
        'avatar': data['image']?.toString() ??
            'https://dummyjson.com/icon/emilys/128',
      });
    } on Exception catch (_) {
      return UserRoleResponse.fromJson({
        'role': isSavedAdmin ? 'admin' : 'customer',
        'id': 1,
        'name': savedEmail.isNotEmpty ? savedEmail.split('@').first : 'User',
        'email': savedEmail.isNotEmpty ? savedEmail : 'user@mail.com',
        'avatar': 'https://dummyjson.com/icon/emilys/128',
      });
    }
  }

  @override
  Future<UploadImageResponse> uploadImage(MultipartFile file) async {
    return UploadImageResponse(
      originalName: file.filename ?? 'image.jpg',
      filename: file.filename ?? 'image.jpg',
      location:
          'https://images.unsplash.com/photo-1523275335684-37898b6baf30?q=80&w=1000',
    );
  }

  @override
  Future<ProductsResponse> numberOfProducts(
    Map<String, dynamic> query,
  ) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '$_baseUrl/products?limit=1',
      );
      final total = response.data?['total'] as int? ?? 194;
      final list = List.generate(
        total,
        (i) => {'title': 'Product $i'},
      );
      return ProductsResponse.fromJson({
        'data': {'products': list},
      });
    } on Exception catch (_) {
      final list = List.generate(
        100,
        (i) => {'title': 'Product $i'},
      );
      return ProductsResponse.fromJson({
        'data': {'products': list},
      });
    }
  }

  @override
  Future<CategoriesResponse> numberOfCategories(
    Map<String, dynamic> query,
  ) async {
    try {
      final response = await _dio.get<dynamic>(
        '$_baseUrl/products/categories',
      );
      final rawList = response.data as List? ?? [];
      final list = List.generate(
        rawList.length,
        (i) => {'name': 'Category $i'},
      );
      return CategoriesResponse.fromJson({
        'data': {'categories': list},
      });
    } on Exception catch (_) {
      final list = List.generate(
        24,
        (i) => {'name': 'Category $i'},
      );
      return CategoriesResponse.fromJson({
        'data': {'categories': list},
      });
    }
  }

  @override
  Future<UsersResponse> numberOfUsers(Map<String, dynamic> query) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '$_baseUrl/users?limit=1',
      );
      final total = response.data?['total'] as int? ?? 208;
      final list = List.generate(
        total,
        (i) => {'name': 'User $i'},
      );
      return UsersResponse.fromJson({
        'data': {'users': list},
      });
    } on Exception catch (_) {
      final list = List.generate(
        50,
        (i) => {'name': 'User $i'},
      );
      return UsersResponse.fromJson({
        'data': {'users': list},
      });
    }
  }

  @override
  Future<GetAllCategoriesResponse> getAllCategories(
    Map<String, dynamic> query,
  ) async {
    try {
      final response = await _dio.get<dynamic>(
        '$_baseUrl/products/categories',
      );
      final rawList = response.data as List? ?? [];

      final categoriesJson = <Map<String, dynamic>>[];
      for (final item in rawList) {
        String slug;
        String name;

        if (item is Map) {
          slug = item['slug']?.toString() ?? 'category';
          name = item['name']?.toString() ?? slug;
        } else {
          slug = item.toString();
          name = _capitalize(slug);
        }

        final image = _getCategoryImage(slug, name);
        categoriesJson.add({
          'id': slug,
          'name': name,
          'image': image,
        });
      }

      return GetAllCategoriesResponse.fromJson({
        'data': {
          'categories': categoriesJson,
        },
      });
    } on Exception catch (e) {
      debugPrint('Error fetching categories: $e');
      return GetAllCategoriesResponse.fromJson({
        'data': {
          'categories': <Map<String, dynamic>>[],
        },
      });
    }
  }

  @override
  Future<CreateCategoriesResponse> createCategory(
    Map<String, dynamic> mutation,
  ) async {
    final variables = mutation['variables'] as Map<String, dynamic>? ?? {};
    final name = variables['name']?.toString() ?? 'Category';
    final image = variables['image']?.toString() ?? '';
    final id = 'cat_${DateTime.now().millisecondsSinceEpoch}';

    return CreateCategoriesResponse.fromJson({
      'data': {
        'addCategory': {
          'id': id,
          'name': name,
          'image': image,
        },
      },
    });
  }

  @override
  Future<GetAllProductsResponse> getAllProducts(
    Map<String, dynamic> query,
  ) async {
    final variables = query['variables'] as Map<String, dynamic>? ?? {};
    final title = variables['title']?.toString();
    final categoryId = variables['categoryId']?.toString();

    var url = '$_baseUrl/products?limit=100';
    if (title != null && title.isNotEmpty) {
      url = '$_baseUrl/products/search?q=$title&limit=100';
    } else if (categoryId != null && categoryId.isNotEmpty) {
      url = '$_baseUrl/products/category/$categoryId?limit=100';
    }

    try {
      final response = await _dio.get<Map<String, dynamic>>(url);
      final rawProducts = response.data?['products'] as List? ?? [];

      final productsJson = <Map<String, dynamic>>[];

      for (final p in rawProducts) {
        if (p is! Map) continue;
        final map = Map<String, dynamic>.from(p);

        final id = map['id']?.toString() ?? '1';
        final pTitle = map['title']?.toString() ?? '';
        final pDesc = map['description']?.toString() ?? '';
        final pPrice = (map['price'] as num?)?.toInt() ?? 0;

        final rawImages = map['images'] as List? ?? [];
        final imageList = rawImages.map((e) => e.toString()).toList();
        if (imageList.isEmpty && map['thumbnail'] != null) {
          imageList.add(map['thumbnail'].toString());
        }

        final catSlug = map['category']?.toString() ?? 'general';
        final catName = _capitalize(catSlug);
        final catImage = _getCategoryImage(catSlug, catName);

        productsJson.add({
          'id': id,
          'title': pTitle,
          'description': pDesc,
          'price': pPrice,
          'images': imageList,
          'category': {
            'id': catSlug,
            'name': catName,
            'image': catImage,
          },
        });
      }

      return GetAllProductsResponse.fromJson({
        'data': {
          'products': productsJson,
        },
      });
    } on Exception catch (e) {
      debugPrint('Error fetching products: $e');
      return GetAllProductsResponse.fromJson({
        'data': {
          'products': <Map<String, dynamic>>[],
        },
      });
    }
  }

  @override
  Future<void> deleteCategory(Map<String, dynamic> mutation) async {}

  @override
  Future<void> updateCategory(Map<String, dynamic> mutation) async {}

  @override
  Future<void> createProduct(Map<String, dynamic> mutation) async {
    final variables = mutation['variables'] as Map<String, dynamic>? ?? {};
    try {
      await _dio.post<dynamic>(
        '$_baseUrl/products/add',
        data: variables,
      );
    } on Exception catch (_) {}
  }

  @override
  Future<void> deleteProduct(Map<String, dynamic> mutation) async {
    final variables = mutation['variables'] as Map<String, dynamic>? ?? {};
    final id = variables['categoryId']?.toString() ?? '1';
    try {
      await _dio.delete<dynamic>('$_baseUrl/products/$id');
    } on Exception catch (_) {}
  }

  @override
  Future<void> updateProduct(Map<String, dynamic> mutation) async {
    final variables = mutation['variables'] as Map<String, dynamic>? ?? {};
    final id = variables['id']?.toString() ?? '1';
    try {
      await _dio.put<dynamic>(
        '$_baseUrl/products/$id',
        data: variables,
      );
    } on Exception catch (_) {}
  }

  @override
  Future<GetAllUsersResponse> getAllUsers(Map<String, dynamic> query) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '$_baseUrl/users?limit=100',
      );
      final rawUsers = response.data?['users'] as List? ?? [];

      final usersJson = <Map<String, dynamic>>[];
      for (final u in rawUsers) {
        if (u is! Map) continue;
        final map = Map<String, dynamic>.from(u);
        final id = map['id']?.toString();
        final name = '${map['firstName'] ?? ''} ${map['lastName'] ?? ''}'
            .trim();
        final email = map['email']?.toString();

        usersJson.add({
          'id': id,
          'name': name,
          'email': email,
        });
      }

      return GetAllUsersResponse.fromJson({
        'data': {
          'users': usersJson,
        },
      });
    } on Exception catch (e) {
      debugPrint('Error fetching users: $e');
      return GetAllUsersResponse.fromJson({
        'data': {
          'users': <Map<String, dynamic>>[],
        },
      });
    }
  }

  @override
  Future<void> deleteUser(Map<String, dynamic> query) async {
    final variables = query['variables'] as Map<String, dynamic>? ?? {};
    final userId = variables['userId']?.toString() ?? '1';
    try {
      await _dio.delete<dynamic>('$_baseUrl/users/$userId');
    } on Exception catch (_) {}
  }

  String _capitalize(String s) {
    if (s.isEmpty) return s;
    return s.split('-').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1);
    }).join(' ');
  }

  String _getCategoryImage(String slug, String name) {
    final key = slug.toLowerCase();
    if (key.contains('beauty') ||
        key.contains('skin') ||
        key.contains('cosmetic')) {
      return 'https://images.unsplash.com/photo-1596462502278-27bfdc403348?q=80&w=1000';
    } else if (key.contains('fragrance') || key.contains('perfume')) {
      return 'https://images.unsplash.com/photo-1541643600914-78b084683601?q=80&w=1000';
    } else if (key.contains('furniture') || key.contains('home')) {
      return 'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?q=80&w=1000';
    } else if (key.contains('grocery') || key.contains('food')) {
      return 'https://images.unsplash.com/photo-1542838132-92c53300491e?q=80&w=1000';
    } else if (key.contains('laptop') || key.contains('computer')) {
      return 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?q=80&w=1000';
    } else if (key.contains('shirt') ||
        key.contains('cloth') ||
        key.contains('dress') ||
        key.contains('wear')) {
      return 'https://images.unsplash.com/photo-1523381210434-271e8be1f52b?q=80&w=1000';
    } else if (key.contains('shoe') ||
        key.contains('sneaker') ||
        key.contains('foot')) {
      return 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?q=80&w=1000';
    } else if (key.contains('watch') || key.contains('clock')) {
      return 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?q=80&w=1000';
    } else if (key.contains('mobile') ||
        key.contains('phone') ||
        key.contains('tablet')) {
      return 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?q=80&w=1000';
    } else if (key.contains('sunglass') ||
        key.contains('glass') ||
        key.contains('eyewear')) {
      return 'https://images.unsplash.com/photo-1511499767150-a48a237f0083?q=80&w=1000';
    } else if (key.contains('bag') ||
        key.contains('jewel') ||
        key.contains('accessories')) {
      return 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?q=80&w=1000';
    } else if (key.contains('vehicle') ||
        key.contains('car') ||
        key.contains('motor')) {
      return 'https://images.unsplash.com/photo-1503376780353-7e6692767b70?q=80&w=1000';
    } else if (key.contains('sport') || key.contains('outdoor')) {
      return 'https://images.unsplash.com/photo-1517649763962-0c623266010b?q=80&w=1000';
    }
    return 'https://images.unsplash.com/photo-1555421689-491a97ff2040?q=80&w=1000';
  }
}
