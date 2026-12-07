import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/'
    'models/update_category_request_body.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/repos/'
    'categories_admin_repo.dart';

part 'update_category_event.dart';

part 'update_category_state.dart';

part 'update_category_bloc.freezed.dart';

class UpdateCategoryBloc
    extends Bloc<UpdateCategoryEvent, UpdateCategoryState> {
  UpdateCategoryBloc(this._updateCategoryRepo)
    : super(const UpdateCategoryState.initial()){
    on<NewUpdateCategoryEvent>(_updateCategory);
  }
  final CategoriesAdminRepo _updateCategoryRepo;

  // Update Category
Future<void> _updateCategory(
    NewUpdateCategoryEvent event,
    Emitter<UpdateCategoryState> emit,
    )async{
  emit(const UpdateCategoryState.loading());
  final result = await _updateCategoryRepo.updateCategory(body: event.body);
  result.when(
    success: (data) {
      emit(const UpdateCategoryState.success());
    },
    failure: (error) {
      emit(UpdateCategoryState.error(message: error));
    },
  );
}
}
