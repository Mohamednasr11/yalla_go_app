import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/models/'
    'get_all_products_response.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/'
    'repos/products_repo.dart';

part 'bloc.freezed.dart';
part 'event.dart';
part 'state.dart';

class GetAllProductsBloc
    extends Bloc<GetAllProductsEvent, GetAllProductsState> {
  GetAllProductsBloc(this._repo) : super(const GetAllProductsState.initial()) {
    on<FetchAllProducts>(_getAllProducts);
  }

  final ProductsRepo _repo;

  FutureOr<void> _getAllProducts(
    FetchAllProducts event,
    Emitter<GetAllProductsState> emit,
  ) async {
    if (event.isNotLoading) {
      emit(const GetAllProductsState.loading());
    }
    try {
      final result = await _repo.getAllProducts();
      result.when(
        success: (data) {
          if (data.productsCount.isEmpty) {
            return 'Products is Empty';
          } else {
            emit(GetAllProductsState.success(data.productsCount));
          }
        },

        failure: (errorHandler) {
          emit(GetAllProductsState.error(message: errorHandler));
        },
      );
    } on Exception catch (e) {
      emit(GetAllProductsState.error(message: e.toString()));
    }
  }
}
