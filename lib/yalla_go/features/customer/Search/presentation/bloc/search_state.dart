import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/models/get_all_products_response.dart';

part 'search_state.freezed.dart';

@freezed
abstract class SearchState with _$SearchState {
  const factory SearchState.initial({String? selectedCategoryId}) = _Initial;

  const factory SearchState.loading({String? selectedCategoryId}) = _Loading;

  const factory SearchState.success(
    List<GetAllProductsModel> products, {
    String? selectedCategoryId,
  }) = _Success;

  const factory SearchState.empty({String? selectedCategoryId}) = _Empty;

  const factory SearchState.error(
    String message, {
    String? selectedCategoryId,
  }) = _Error;
}
