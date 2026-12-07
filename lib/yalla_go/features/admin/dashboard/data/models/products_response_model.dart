

import 'package:freezed_annotation/freezed_annotation.dart';
part 'products_response_model.g.dart';
@JsonSerializable()
class ProductsResponse {
  const ProductsResponse(this.data);

  factory ProductsResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductsResponseFromJson(json);
  final ProductsResponseData data;
  String get productsListNumbers{
    if(data.productsList!.isEmpty){
      return '0';
    }
    return data.productsList!.length.toString();
  }
}

@JsonSerializable()
class ProductsResponseData {
  const ProductsResponseData(this.productsList);

  factory ProductsResponseData.fromJson(Map<String, dynamic> json) =>
      _$ProductsResponseDataFromJson(json);
  @JsonKey(name: 'products')
  final List<ProductsResponseModel>? productsList;
}

@JsonSerializable()
class ProductsResponseModel {
  const ProductsResponseModel(this.title);

  factory ProductsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ProductsResponseModelFromJson(json);
  final String title;
}
