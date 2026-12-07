// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_categories_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateCategoriesResponse _$CreateCategoriesResponseFromJson(
  Map<String, dynamic> json,
) => CreateCategoriesResponse(
  CreateCategoryDataModel.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CreateCategoriesResponseToJson(
  CreateCategoriesResponse instance,
) => <String, dynamic>{'data': instance.data};

CreateCategoryDataModel _$CreateCategoryDataModelFromJson(
  Map<String, dynamic> json,
) => CreateCategoryDataModel(
  CreateCategoriesModel.fromJson(json['addCategory'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CreateCategoryDataModelToJson(
  CreateCategoryDataModel instance,
) => <String, dynamic>{'addCategory': instance.category};

CreateCategoriesModel _$CreateCategoriesModelFromJson(
  Map<String, dynamic> json,
) => CreateCategoriesModel(
  json['id'] as String,
  json['name'] as String,
  json['image'] as String,
);

Map<String, dynamic> _$CreateCategoriesModelToJson(
  CreateCategoriesModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'image': instance.image,
};
