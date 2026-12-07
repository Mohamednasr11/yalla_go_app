
part of'get_all_categories_admin_bloc.dart';

@freezed
class GetAllCategoriesAdminState with _$GetAllCategoriesAdminState {
  const factory GetAllCategoriesAdminState.loading() = GetAllCategoriesLoading;

  const factory GetAllCategoriesAdminState.success({
    required List<GetAllCategoriesModel> categories,
  }) = GetAllCategoriesSuccess;

  const factory GetAllCategoriesAdminState.empty() = EmptyCategoryState;

  const factory GetAllCategoriesAdminState.error({
    required String message,
  }) = GetAllCategoriesError;
}
