import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/models/'
    'create_product_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/'
    'repos/products_repo.dart';

part 'state.dart';

part 'event.dart';

part 'bloc.freezed.dart';

class CreateProductBloc extends Bloc<CreateProductEvent, CreateProductState> {
  CreateProductBloc(this._repo) : super(const CreateProductState.initial()) {
    on<CreateProductsEvent>(_createProducts);
  }

  final ProductsRepo _repo;

  FutureOr<void> _createProducts(
    CreateProductsEvent event,
    Emitter<CreateProductState> emit,
  ) async {
    emit(const CreateProductState.loading());

    final result = await _repo.createProduct(body: event.body);

    result.when(
      success: (data) {
        emit(const CreateProductState.success());
      },
      failure: (error) {
        emit(CreateProductState.error(message: error));
      },
    );
  }
}
