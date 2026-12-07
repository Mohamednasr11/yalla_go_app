import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/data/repos/dashboard_repo.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/products/products_event.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/products/products_state.dart';

class ProductsNumberBloc
    extends Bloc<ProductsNumberEvent, ProductsNumberState> {
  ProductsNumberBloc(this._dashboardRepo)
    : super(const ProductsNumberState.loading()) {
    on<GetProductsNumberEvent>(_getProductsNumber);
  }

  final DashboardRepo _dashboardRepo;

  FutureOr<void> _getProductsNumber(
    GetProductsNumberEvent event,
    Emitter<ProductsNumberState> emit,
  ) async {
    emit(const ProductsNumberState.loading());
    await _fetchProductsNumber(emit);
  }


  Future<void> _fetchProductsNumber(Emitter<ProductsNumberState> emit) async {
    final result = await _dashboardRepo.numberOfProducts();

    result.when(
      success: (data) {
        emit(
          ProductsNumberState.success(productsCount: data.productsListNumbers),
        );
      },
      failure: (error) {
        emit(ProductsNumberState.error(message: error));
      },
    );
  }
}
