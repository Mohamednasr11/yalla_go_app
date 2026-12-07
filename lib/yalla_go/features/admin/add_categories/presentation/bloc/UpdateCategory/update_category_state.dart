part of 'update_category_bloc.dart';
@freezed
class UpdateCategoryState with _$UpdateCategoryState{
  // initial
  const factory UpdateCategoryState.initial()=_UpdateCategoryInitial;
  // loading
  const factory UpdateCategoryState.loading()=_UpdateCategoryLoading;
  // success
  const factory UpdateCategoryState.success() =
      _UpdateCategorySuccess;
  // error
  const factory UpdateCategoryState.error({required String message}) =
      _UpdateCategoryError;
}
