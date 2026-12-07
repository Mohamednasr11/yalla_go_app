import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/data/repos/dashboard_repo.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/categories/categories_event.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/categories/categories_state.dart';

class CategoriesNumberBloc
    extends Bloc<CategoriesNumberEvent, CategoriesNumberState> {
  CategoriesNumberBloc(this._dashboardRepo)
    : super(const CategoriesNumberState.loading()) {
    on<GetCategoriesNumberEvent>(_getCategoriesNumber);
  }

  final DashboardRepo _dashboardRepo;

  FutureOr<void> _getCategoriesNumber(
    GetCategoriesNumberEvent event,
    Emitter<CategoriesNumberState> emit,
  ) async {
    emit(const CategoriesNumberState.loading());
    await _fetchCategoriesNumber(emit);
  }


  Future<void> _fetchCategoriesNumber(
    Emitter<CategoriesNumberState> emit,
  ) async {
    final result = await _dashboardRepo.numberOfCategories();

    result.when(
      success: (data) {
        emit(
          CategoriesNumberState.success(
            categoriesCount: data.categoriesListNumbers,
          ),
        );
      },
      failure: (error) {
        emit(CategoriesNumberState.error(message: error));
      },
    );
  }
}
