import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/models/get_all_categories.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/models/get_all_products_response.dart';

part 'home_state.freezed.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = _Initial;

  const factory HomeState.loading() = _Loading;

  const factory HomeState.success({
    required List<GetAllCategoriesModel> categories,
    required List<GetAllProductsModel> products,
  }) = _Success;

  const factory HomeState.error({required String message}) = _Error;
}
