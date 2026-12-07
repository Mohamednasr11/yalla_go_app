import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/'
    'repos/products_repo.dart';

part 'bloc.freezed.dart';

part 'state.dart';

part 'event.dart';

class DeleteProductBloc extends Bloc<DeleteProductEvent, DeleteProductState> {
  DeleteProductBloc(this._productsRepo)
    : super(const DeleteProductState.initial()) {
    on<DeleteProductsEvent>(_deleteProduct);
  }

  final ProductsRepo _productsRepo;

  FutureOr<void> _deleteProduct(
    DeleteProductsEvent event,
    Emitter<DeleteProductState> emit,
  ) async {
    final productId = event.mapOrNull(
      deleteProduct: (value) => value.productId,
    );
    if (productId == null) return;
    emit(DeleteProductState.loading(productId: productId));
    final response = await _productsRepo.deleteProduct(productId: productId);
    response.when(
      success: (data) {
        emit(const DeleteProductState.success());
      },
      failure: (message) {
        emit(DeleteProductState.error(message: message));
      },
    );
  }
}
