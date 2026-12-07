// Respponse
import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_categories_response.g.dart';

@JsonSerializable()
class CreateCategoriesResponse {
  CreateCategoriesResponse(this.data);

  factory CreateCategoriesResponse.fromJson(Map<String, dynamic> json) =>
      _$CreateCategoriesResponseFromJson(json);

  final CreateCategoryDataModel data;
}

@JsonSerializable()
class CreateCategoryDataModel {
  CreateCategoryDataModel(this.category);

  factory CreateCategoryDataModel.fromJson(Map<String, dynamic> json) =>
      _$CreateCategoryDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$CreateCategoryDataModelToJson(this);

  @JsonKey(name: 'addCategory')
  final CreateCategoriesModel category;
}

@JsonSerializable()
class CreateCategoriesModel {
  CreateCategoriesModel(this.id, this.name, this.image);

  factory CreateCategoriesModel.fromJson(Map<String, dynamic> json) =>
      _$CreateCategoriesModelFromJson(json);

  Map<String, dynamic> toJson() => _$CreateCategoriesModelToJson(this);

  final String id;
  final String name;
  final String image;
}
