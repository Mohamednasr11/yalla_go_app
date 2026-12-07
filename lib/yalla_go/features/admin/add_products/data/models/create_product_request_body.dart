import 'package:json_annotation/json_annotation.dart';

part 'create_product_request_body.g.dart';

@JsonSerializable()
class CreateProductRequestBody {
  const CreateProductRequestBody({
    required this.title,
    required this.price,
    required this.description,
    required this.imageList,
    required this.categoryId,
  });

  factory CreateProductRequestBody.fromJson(Map<String, dynamic> json) =>
      _$CreateProductRequestBodyFromJson(json);
  final String title;
  final double price;
  final String description;
  @JsonKey(name: 'images')
  final List<String> imageList;
  final double categoryId;

  Map<String, dynamic> toJson() => _$CreateProductRequestBodyToJson(this);
}
