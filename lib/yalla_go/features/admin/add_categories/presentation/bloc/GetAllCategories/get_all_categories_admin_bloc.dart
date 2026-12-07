import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/data/'
    'models/get_all_categories.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/repos/'
    'categories_admin_repo.dart';
part 'get_all_categories_admin_event.dart';
part 'get_all_categories_admin_state.dart';
part 'get_all_categories_admin_bloc.freezed.dart';



class GetAllCategoriesAdminBloc
    extends Bloc<GetAllCategoriesAdminEvent, GetAllCategoriesAdminState> {
  GetAllCategoriesAdminBloc(this._categoriesAdminRepo)
      : super(const GetAllCategoriesAdminState.loading()) {
    on<GetAllCategoriesEvent>(_getAllCategories);
  }

  final CategoriesAdminRepo _categoriesAdminRepo;

  Future<void> _getAllCategories(
    GetAllCategoriesEvent event,
    Emitter<GetAllCategoriesAdminState> emit,
  ) async {
    emit(const GetAllCategoriesAdminState.loading());

    final result = await _categoriesAdminRepo.getAllCategories();

    result.when(
      success: (data) {
        if (data.data.categoriesList.isEmpty) {
          emit(const GetAllCategoriesAdminState.empty());
        } else {
          emit(GetAllCategoriesAdminState.success(
            categories: data.categoriesCount,
          ));
        }
      },
      failure: (error) {
        emit(GetAllCategoriesAdminState.error(message: error));
      },
    );
  }
}
