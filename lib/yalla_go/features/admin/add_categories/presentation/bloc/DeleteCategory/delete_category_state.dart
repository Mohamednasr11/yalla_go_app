part of 'delete_category_bloc.dart';

@freezed
class DeleteCategoryState with _$DeleteCategoryState {
  // initial
  const factory DeleteCategoryState.initial() = _Initial;

  // loading
  const factory DeleteCategoryState.loading({required String categoryId}) =
      _Loading;

  // success
  const factory DeleteCategoryState.success() = _Success;

  // error
  const factory DeleteCategoryState.error({required String message}) = _Error;
}
