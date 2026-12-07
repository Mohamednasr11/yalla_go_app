// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_product_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateProductRequestBody _$UpdateProductRequestBodyFromJson(
  Map<String, dynamic> json,
) => UpdateProductRequestBody(
  title: json['title'] as String,
  images: (json['images'] as List<dynamic>).map((e) => e as String).toList(),
  id: json['id'] as String,
  price: (json['price'] as num).toDouble(),
);

Map<String, dynamic> _$UpdateProductRequestBodyToJson(
  UpdateProductRequestBody instance,
) => <String, dynamic>{
  'title': instance.title,
  'price': instance.price,
  'images': instance.images,
  'id': instance.id,
};
