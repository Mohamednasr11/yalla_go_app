// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_categories_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateCategoriesRequestBody _$CreateCategoriesRequestBodyFromJson(
  Map<String, dynamic> json,
) => CreateCategoriesRequestBody(
  image: json['image'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$CreateCategoriesRequestBodyToJson(
  CreateCategoriesRequestBody instance,
) => <String, dynamic>{'name': instance.name, 'image': instance.image};
