part of 'bloc.dart';

@freezed
class UpdateProductEvent with _$UpdateProductEvent {
  // started
  const factory UpdateProductEvent.started() = Started;

  // Update
  const factory UpdateProductEvent.updateProduct({
    required UpdateProductRequestBody body,
  }) = NewUpdateProductEvent;
}
