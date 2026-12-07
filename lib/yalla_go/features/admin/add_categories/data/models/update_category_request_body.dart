import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_category_request_body.g.dart';

@JsonSerializable()
class UpdateCategoryRequestBody {
  UpdateCategoryRequestBody({
    required this.id,
    required this.image,
    required this.name,
  });

  final String id;
  final String image;
  final String name;

  Map<String, dynamic> toJson() => _$UpdateCategoryRequestBodyToJson(this);
}
