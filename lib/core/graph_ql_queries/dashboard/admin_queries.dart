import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/models/create_categories_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/models/update_category_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/models/create_product_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/models/update_product_request_body.dart';

class AdminQueries {
  factory AdminQueries() {
    return instance;
  }

  const AdminQueries._();

  static const AdminQueries instance = AdminQueries._();

  // Get All Categories
  Map<String, dynamic> getAllCategories() {
    return {
      'query': '''
        {
          categories {
            id
            name
            image
          }
        }
      ''',
    };
  }

  // Create Category
  Map<String, dynamic> createCategory({
    required CreateCategoriesRequestBody body,
  }) {
    return {
      'query': r'''
        mutation CreateCategory($name: String!, $image: String!) {
          addCategory(data: { name: $name, image: $image }) {
            id
            name
            image
          }
        }
      ''',
      'variables': {
        'name': body.name,
        'image': body.image,
      },
    };
  }

  // Delete category
  Map<String, dynamic> deleteCategory({required String categoryId}) {
    return {
      'query': r'''
      mutation DeleteCategory($categoryId: ID!) {
        deleteCategory(id: $categoryId)
      }
      ''',
      'variables': {
        'categoryId': categoryId,
      },
    };
  }

  // Update Category
  Map<String, dynamic> updateCategory({
    required UpdateCategoryRequestBody body,
  }) {
    return {
      'query': r'''
      mutation UpdateCategory($categoryId: ID!, $name: String!, $image: String!) {
        updateCategory(id: $categoryId, changes: { name: $name, image: $image }) {
          id
          name
          image
        }
      }
      ''',
      'variables': {
        'categoryId': body.id,
        'name': body.name,
        'image': body.image,
      },
    };
  }

  // Get All Products (With optional filters)
  Map<String, dynamic> getAllProducts({String? title, String? categoryId}) {
    return {
      'query': r'''
      query GetAllProducts($title: String, $categoryId: Float) {
        products(title: $title, categoryId: $categoryId) {
          id
          title
          description
          price
          images
          category {
            id
            name
            image
          }
        }
      }
    ''',
      'variables': {
        if (title != null) 'title': title,
        if (categoryId != null) 'categoryId': double.tryParse(categoryId),
      },
    };
  }

  // Create Product
  Map<String, dynamic> createProduct({
    required CreateProductRequestBody body,
  }) {
    return {
      'query': r'''
        mutation CreateProduct($title: String!, $price: Float!, $description: String!, $images: [String!]!, $categoryId: Float!) {
          addProduct(
            data: {
              title: $title,
              price: $price,
              description: $description,
              images: $images,
              categoryId: $categoryId
            }
          ) {
            title
          }
        }
      ''',
      'variables': {
        'title': body.title,
        'price': body.price,
        'description': body.description,
        'images': body.imageList,
        'categoryId': body.categoryId,
      },
    };
  }

  // Delete Product
  Map<String, dynamic> deleteProduct({required String categoryId}) {
    return {
      'query': r'''
      mutation DeleteProduct($categoryId: ID!) {
        deleteProduct(id: $categoryId)
      }
      ''',
      'variables': {
        'categoryId': categoryId,
      },
    };
  }

  // Update Product
  Map<String, dynamic> updateProduct({required UpdateProductRequestBody body}) {
    return {
      'query': r'''
      mutation UpdateProduct($id: ID!, $title: String!, $price: Float!, $images: [String!]!) {
        updateProduct(id: $id, changes: { title: $title, price: $price, images: $images }) {
          title
          price
          images
        }
      }
      ''',
      'variables': {
        'id': body.id,
        'title': body.title,
        'price': body.price,
        'images': body.images,
      },
    };
  }

  // Get All Users
  Map<String, dynamic> getAllUsers() {
    return {
      'query': '''
        {
          users {
            id
            name
            email
          }
        }
      ''',
    };
  }

  // Delete user
  Map<String, dynamic> deleteUser({required String userId}) {
    return {
      'query': r'''
    mutation DeleteUser($userId: ID!) {
      deleteUser(id: $userId)
    }
    ''',
      'variables': {
        'userId': userId,
      },
    };
  }
}
