part of 'bloc.dart';

@freezed
class DeleteProductState with _$DeleteProductState {
  // initial state
  const factory DeleteProductState.initial() = _Initial;

  // loading state
  const factory DeleteProductState.loading({required String productId}) =
      _Loading;

  // success
  const factory DeleteProductState.success() = _Success;

  // error state
  const factory DeleteProductState.error({required String message}) = _Error;
}
