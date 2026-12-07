// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categories_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoriesResponse _$CategoriesResponseFromJson(Map<String, dynamic> json) =>
    CategoriesResponse(
      CategoriesResponseData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CategoriesResponseToJson(CategoriesResponse instance) =>
    <String, dynamic>{'data': instance.categoriesModel};

CategoriesResponseData _$CategoriesResponseDataFromJson(
  Map<String, dynamic> json,
) => CategoriesResponseData(
  (json['categories'] as List<dynamic>?)
      ?.map((e) => CategoriesResponseModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CategoriesResponseDataToJson(
  CategoriesResponseData instance,
) => <String, dynamic>{'categories': instance.categoriesList};

CategoriesResponseModel _$CategoriesResponseModelFromJson(
  Map<String, dynamic> json,
) => CategoriesResponseModel(json['name'] as String?);

Map<String, dynamic> _$CategoriesResponseModelToJson(
  CategoriesResponseModel instance,
) => <String, dynamic>{'name': instance.name};
