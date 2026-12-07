import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_product_request_body.g.dart';

@JsonSerializable()
class UpdateProductRequestBody {

  const UpdateProductRequestBody({
    required this.title,
    required this.images,
    required this.id,
    required this.price
  });
  final String title;
  final double price;
  final List<String> images;
  final String id;
}
