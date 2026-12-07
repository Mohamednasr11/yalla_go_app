import 'package:freezed_annotation/freezed_annotation.dart';

part 'products_state.freezed.dart';

@freezed
class ProductsNumberState with _$ProductsNumberState {
  const factory ProductsNumberState.loading() = ProductsNumberLoadingState;
  const factory ProductsNumberState.success({required String productsCount}) =
      ProductsNumberSuccessState;
  const factory ProductsNumberState.error({required String message}) =
      ProductsNumberErrorState;
}
