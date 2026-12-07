import 'package:freezed_annotation/freezed_annotation.dart';

part 'categories_response_model.g.dart';

@JsonSerializable()
class CategoriesResponse {
  const CategoriesResponse(this.categoriesModel);

  factory CategoriesResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoriesResponseFromJson(json);

  @JsonKey(name: 'data')
  final CategoriesResponseData categoriesModel;

  String get categoriesListNumbers {
    if (categoriesModel.categoriesList == null ||
        categoriesModel.categoriesList!.isEmpty) {
      return '0';
    }
    return categoriesModel.categoriesList!.length.toString();
  }
}

@JsonSerializable()
class CategoriesResponseData {
  const CategoriesResponseData(this.categoriesList);

  factory CategoriesResponseData.fromJson(Map<String, dynamic> json) =>
      _$CategoriesResponseDataFromJson(json);

  @JsonKey(name: 'categories')
  final List<CategoriesResponseModel>? categoriesList;
}

@JsonSerializable()
class CategoriesResponseModel {
  const CategoriesResponseModel(this.name);

  factory CategoriesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CategoriesResponseModelFromJson(json);

  final String? name;
}
