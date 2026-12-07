part of 'delete_category_bloc.dart';

@freezed
class DeleteCategoryEvent with _$DeleteCategoryEvent {
  // started
  const factory DeleteCategoryEvent.started() = _Started;

  // delete
  const factory DeleteCategoryEvent.deleteCategory({
    required String categoryId,
  }) = _DeleteCategory;
}
