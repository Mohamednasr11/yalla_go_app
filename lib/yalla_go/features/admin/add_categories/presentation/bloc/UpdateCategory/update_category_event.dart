part of 'update_category_bloc.dart';
@freezed
class UpdateCategoryEvent with _$UpdateCategoryEvent {
  // started
  const factory UpdateCategoryEvent.started() = Started;

  // Update
  const factory UpdateCategoryEvent.updateCategory({
    required UpdateCategoryRequestBody body,
  }) = NewUpdateCategoryEvent;
}
