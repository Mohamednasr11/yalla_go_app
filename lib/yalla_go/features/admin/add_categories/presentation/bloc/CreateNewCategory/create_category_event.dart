import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/models/create_categories_request_body.dart';

part 'create_category_event.freezed.dart';

@freezed
class CreateCategoryEvent with _$CreateCategoryEvent {
  // Started
  const factory CreateCategoryEvent.started() = _Started;

  // Create Category
  const factory CreateCategoryEvent.createCategory({
    required CreateCategoriesRequestBody body,
  }) = CreateNewCategory;
}
