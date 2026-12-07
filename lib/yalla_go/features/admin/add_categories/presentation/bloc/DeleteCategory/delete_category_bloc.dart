import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/repos/'
    'categories_admin_repo.dart';

part 'delete_category_bloc.freezed.dart';

part 'delete_category_event.dart';

part 'delete_category_state.dart';

class DeleteCategoryBloc
    extends Bloc<DeleteCategoryEvent, DeleteCategoryState> {
  DeleteCategoryBloc(this._categoriesAdminRepo)
    : super(const DeleteCategoryState.initial()) {
    on<DeleteCategoryEvent>(_deleteCategory);
  }

  final CategoriesAdminRepo _categoriesAdminRepo;

  FutureOr<void> _deleteCategory(
    DeleteCategoryEvent event,
    Emitter<DeleteCategoryState> emit,
  ) async {
    final categoryId = event.mapOrNull(

      deleteCategory: (value) => value.categoryId,
    );
    if (categoryId == null) return;
    emit( DeleteCategoryState.loading(categoryId: categoryId));
    final response = await _categoriesAdminRepo.deleteCategory(
      categoryId: categoryId,
    );
    response.when(
      success: (data) {
        emit(const DeleteCategoryState.success());
      },
      failure: (message) {
        emit(DeleteCategoryState.error(message: message));
      },
    );
  }
}
