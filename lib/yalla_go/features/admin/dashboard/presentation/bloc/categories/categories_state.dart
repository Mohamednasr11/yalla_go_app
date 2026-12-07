import 'package:freezed_annotation/freezed_annotation.dart';

part 'categories_state.freezed.dart';

@freezed
class CategoriesNumberState with _$CategoriesNumberState {
  const factory CategoriesNumberState.loading() = CategoriesNumberLoadingState;

  const factory CategoriesNumberState.success({
    required String categoriesCount,
  }) = CategoriesNumberSuccessState;

  const factory CategoriesNumberState.error({required String message}) =
      CategoriesNumberErrorState;
}
