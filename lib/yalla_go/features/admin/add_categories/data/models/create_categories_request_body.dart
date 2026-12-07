import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_categories_request_body.g.dart';

@JsonSerializable()
class CreateCategoriesRequestBody {
  CreateCategoriesRequestBody({required this.image,required this.name});

  final String name;
  final String image;

  Map<String, dynamic> toJson() => _$CreateCategoriesRequestBodyToJson(this);
}
