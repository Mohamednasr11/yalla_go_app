part of 'bloc.dart';

@freezed
class GetAllProductsState with _$GetAllProductsState {
  const factory GetAllProductsState.initial() = _initial;

  const factory GetAllProductsState.loading() = _loading;

  const factory GetAllProductsState.success(
    List<GetAllProductsModel> products,
  ) = _success;

  const factory GetAllProductsState.error({required String message}) = _error;
}
