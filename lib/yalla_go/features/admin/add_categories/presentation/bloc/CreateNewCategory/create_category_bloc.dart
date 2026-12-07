import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/'
    'presentation/bloc/CreateNewCategory/create_category_event.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/'
    'presentation/bloc/CreateNewCategory/create_category_state.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/repos/'
    'categories_admin_repo.dart';

class CreateCategoryBloc
    extends Bloc<CreateCategoryEvent, CreateCategoryState> {
  CreateCategoryBloc(this._newCategory)
    : super(const CreateCategoryState.initial()) {
    on<CreateNewCategory>(_createNewCategory);
  }

  final CategoriesAdminRepo _newCategory;

  Future<void> _createNewCategory(
    CreateNewCategory event,
    Emitter<CreateCategoryState> emit,
  ) async {
    emit(const CreateCategoryState.loading());
    final result = await _newCategory.createCategory(body: event.body);
    result.when(
      success: (data) {
        emit(CreateCategoryState.success(data));
      },
      failure: (error) {
        emit(CreateCategoryState.error(message: error));
      },
    );
  }
}
