import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/data/repos/products_repo.dart';
import 'package:yalla_go_app/yalla_go/features/customer/Search/presentation/bloc/search_event.dart';
import 'package:yalla_go_app/yalla_go/features/customer/Search/presentation/bloc/search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc(this._productsRepo) : super(const SearchState.initial()) {
    on<SearchProducts>(_onSearchProducts);
    on<SearchProductsByCategory>(_onSearchProductsByCategory);
  }

  final ProductsRepo _productsRepo;

  FutureOr<void> _onSearchProducts(
    SearchProducts event,
    Emitter<SearchState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(const SearchState.initial());
      return;
    }

    emit(const SearchState.loading());

    final result = await _productsRepo.getAllProducts(title: event.query);

    result.when(
      success: (data) {
        if (data.productsCount.isEmpty) {
          emit(const SearchState.empty());
        } else {
          emit(SearchState.success(data.productsCount, ));
        }
      },
      failure: (message) {
        emit(SearchState.error(message));
      },
    );
  }

  FutureOr<void> _onSearchProductsByCategory(
    SearchProductsByCategory event,
    Emitter<SearchState> emit,
  ) async {
    emit(SearchState.loading(selectedCategoryId: event.categoryId));

    final result = await _productsRepo.getAllProducts(
      categoryId: event.categoryId,
    );

    result.when(
      success: (data) {
        if (data.productsCount.isEmpty) {
          emit(SearchState.empty(selectedCategoryId: event.categoryId));
        } else {
          emit(SearchState.success(
            data.productsCount,
            selectedCategoryId: event.categoryId,
          ));
        }
      },
      failure: (message) {
        emit(SearchState.error(message, selectedCategoryId: event.categoryId));
      },
    );
  }
}
