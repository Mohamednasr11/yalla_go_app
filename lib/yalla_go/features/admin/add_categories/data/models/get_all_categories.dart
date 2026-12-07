import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_all_categories.g.dart';

@JsonSerializable()
class GetAllCategoriesResponse {
  GetAllCategoriesResponse(this.data);

  factory GetAllCategoriesResponse.fromJson(Map<String, dynamic> json) =>
      _$GetAllCategoriesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllCategoriesResponseToJson(this);
  final GetAllCategoriesData data;

  List<GetAllCategoriesModel> get categoriesCount {
    if (data.categoriesList.isEmpty) {
      return [];
    }
    return data.categoriesList;
  }

}

@JsonSerializable()
class GetAllCategoriesData {
  GetAllCategoriesData(this.categoriesList);

  factory GetAllCategoriesData.fromJson(Map<String, dynamic> json) =>
      _$GetAllCategoriesDataFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllCategoriesDataToJson(this);
  @JsonKey(name: 'categories')
  final List<GetAllCategoriesModel> categoriesList;
}

@JsonSerializable()
class GetAllCategoriesModel {
  GetAllCategoriesModel(this.name, this.image, this.id);

  factory GetAllCategoriesModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllCategoriesModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllCategoriesModelToJson(this);
  final String? name;
  final String? id;
  final String? image;

}
