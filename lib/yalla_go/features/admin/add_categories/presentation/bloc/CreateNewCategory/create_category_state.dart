import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/models/create_categories_response.dart';

part 'create_category_state.freezed.dart';

@freezed
class CreateCategoryState with _$CreateCategoryState {
  // Initial
  const factory CreateCategoryState.initial() = CreateCategoryInitial;

  // Loading
  const factory CreateCategoryState.loading() = CreateCategoryLoading;

  // Success
  const factory CreateCategoryState.success(CreateCategoriesResponse response) =
      CreateCategorySuccess;

  // Error
  const factory CreateCategoryState.error({required String message}) =
      CreateCategoryError;
}
