import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/models/'
    'update_product_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/'
    'repos/products_repo.dart';

part 'state.dart';

part 'event.dart';

part 'bloc.freezed.dart';

class UpdateProductBloc extends Bloc<UpdateProductEvent, UpdateProductState> {
  UpdateProductBloc(this._productsRepo)
    : super(const UpdateProductState.initial()) {
    on<NewUpdateProductEvent>(_updateProduct);
  }

  final ProductsRepo _productsRepo;

  FutureOr<void> _updateProduct(
    NewUpdateProductEvent event,
    Emitter<UpdateProductState> emit,
  ) async {
    emit(const UpdateProductState.loading());
    final result = await _productsRepo.updateProduct(body: event.body);
    result.when(
      success: (data) {
        emit(const UpdateProductState.success());
      },
      failure: (error) {
        emit(UpdateProductState.error(message: error));
      },
    );
  }
}
