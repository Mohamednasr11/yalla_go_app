part of 'bloc.dart';

@freezed
@freezed
class GetAllProductsEvent with _$GetAllProductsEvent {
  const factory GetAllProductsEvent.started() = _Started;

  const factory GetAllProductsEvent.getAllProducts({
    required bool isNotLoading,
  }) = FetchAllProducts;


}
