part of 'bloc.dart';

@freezed
class CreateProductEvent with _$CreateProductEvent {
  // started
  const factory CreateProductEvent.started() = _Started;

  // create
  const factory CreateProductEvent.create({
    required CreateProductRequestBody body,
  }) = CreateProductsEvent;
}
