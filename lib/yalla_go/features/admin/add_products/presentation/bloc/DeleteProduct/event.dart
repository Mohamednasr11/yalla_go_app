part of 'bloc.dart';

@freezed
class DeleteProductEvent with _$DeleteProductEvent {
  // started
  const factory DeleteProductEvent.started() = _Started;

  // delete
  const factory DeleteProductEvent.deleteProduct({required String productId}) =
      DeleteProductsEvent;
}
