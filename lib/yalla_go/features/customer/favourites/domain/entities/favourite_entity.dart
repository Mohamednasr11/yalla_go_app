import 'package:hive_ce/hive.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/models/get_all_products_response.dart';

part 'favourite_entity.g.dart';

@HiveType(typeId: 0)
class FavouriteEntity extends HiveObject {

  FavouriteEntity({
    required this.id,
    required this.title,
    required this.image,
    required this.price,
    required this.categoryName,
    required this.description,
  });

  factory FavouriteEntity.fromProduct(GetAllProductsModel product) {
    return FavouriteEntity(
      id: product.id ?? '',
      title: product.title ?? '',
      image: (product.image != null && product.image!.isNotEmpty)
          ? product.image![0]
          : '',
      price: product.price?.toDouble() ?? 0.0,
      categoryName: product.category?.name ?? '',
      description: product.description ?? '',
    );
  }
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String image;

  @HiveField(3)
  final double price;

  @HiveField(4)
  final String categoryName;

  @HiveField(5)
  final String description;
}
