import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/models/get_all_categories.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/repos/categories_admin_repo.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/models/get_all_products_response.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/repos/products_repo.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/bloc/home_event.dart';
import 'package:yalla_go_app/yalla_go/features/customer/home/presentation/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._categoriesRepo, this._productsRepo)
    : super(const HomeState.initial()) {
    on<FetchHomeData>(_onFetchHomeData);
  }

  final CategoriesAdminRepo _categoriesRepo;
  final ProductsRepo _productsRepo;

  FutureOr<void> _onFetchHomeData(
    FetchHomeData event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeState.loading());

    final results = await Future.wait([
      _categoriesRepo.getAllCategories(),
      _productsRepo.getAllProducts(),
    ]);

    final categoriesResult = results[0] as ApiResult<GetAllCategoriesResponse>;
    final productsResult = results[1] as ApiResult<GetAllProductsResponse>;

    String? error;
    var categories = <GetAllCategoriesModel>[];
    var products = <GetAllProductsModel>[];

    categoriesResult.when(
      success: (data) {
        categories = data.categoriesCount;
      },
      failure: (e) {
        error = e;
      },
    );

    if (error == null) {
      productsResult.when(
        success: (data) {
          products = data.productsCount;
        },
        failure: (e) {
          error = e;
        },
      );
    }

    if (error != null) {
      emit(HomeState.error(message: error!));
    } else {
      emit(HomeState.success(
        categories: categories,
        products: products,
      ));
    }
  }
}
