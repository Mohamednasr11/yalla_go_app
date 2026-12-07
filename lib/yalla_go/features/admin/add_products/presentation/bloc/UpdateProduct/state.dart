part of 'bloc.dart';

@freezed
class UpdateProductState with _$UpdateProductState {
  // initial
  const factory UpdateProductState.initial() = _UpdateProductInitial;

  // loading
  const factory UpdateProductState.loading() = _UpdateProductLoading;

  // success
  const factory UpdateProductState.success() = _UpdateProductSuccess;

  // error
  const factory UpdateProductState.error({required String message}) =
      _UpdateProductError;
}
