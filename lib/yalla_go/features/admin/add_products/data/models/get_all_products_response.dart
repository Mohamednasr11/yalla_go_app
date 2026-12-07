import 'package:json_annotation/json_annotation.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/domain/'
    'entities/favourite_entity.dart';

part 'get_all_products_response.g.dart';

// response
@JsonSerializable()
class GetAllProductsResponse {
  GetAllProductsResponse(this.data);

  factory GetAllProductsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetAllProductsResponseFromJson(json);

  final GetAllProductsData data;
  List<GetAllProductsModel> get productsCount => data.productsList;


  Map<String, dynamic> toJson() => _$GetAllProductsResponseToJson(this);
}

// data
@JsonSerializable()
class GetAllProductsData {
  GetAllProductsData(this.productsList);

  factory GetAllProductsData.fromJson(Map<String, dynamic> json) =>
      _$GetAllProductsDataFromJson(json);

  @JsonKey(name: 'products')
  final List<GetAllProductsModel> productsList;

  Map<String, dynamic> toJson() => _$GetAllProductsDataToJson(this);
}

// model
@JsonSerializable()
class GetAllProductsModel {
  GetAllProductsModel(
    this.id,
    this.title,
    this.description,
    this.price,
    this.image,
    this.category,
  );

  factory GetAllProductsModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllProductsModelFromJson(json);

  factory GetAllProductsModel.fromFavourite(FavouriteEntity fav) {
    return GetAllProductsModel(
      fav.id,
      fav.title,
      fav.description,
      fav.price.toInt(),
      [fav.image],
      CategoryProduct('', fav.categoryName, ''),
    );
  }

  final String? id;
  final String? title;
  final String? description;
  final int? price;

  @JsonKey(name: 'images')
  final List<String>? image;

  final CategoryProduct? category;

  Map<String, dynamic> toJson() => _$GetAllProductsModelToJson(this);
}

@JsonSerializable()
class CategoryProduct {
  CategoryProduct(this.id, this.name, this.image);

  factory CategoryProduct.fromJson(Map<String, dynamic> json) =>
      _$CategoryProductFromJson(json);

  final String? id;
  final String? name;
  final String? image;

  Map<String, dynamic> toJson() => _$CategoryProductToJson(this);
}
