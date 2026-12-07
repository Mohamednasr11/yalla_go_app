import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/data/model/get_all_users_response.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/data/repos/get_all_users_repo.dart';

part 'event.dart';

part 'state.dart';

part 'bloc.freezed.dart';

class GetAllUsersBloc extends Bloc<GetAllUsersEvent, GetAllUsersState> {
  GetAllUsersBloc(this._repo) : super(const GetAllUsersState.loading()) {
    on<GetAllUserEvent>(_getAllUsers);
  }

  final GetAllUsersRepo _repo;

  FutureOr<void> _getAllUsers(
    GetAllUserEvent event,
    Emitter<GetAllUsersState> emit,
  ) async {
    emit(const GetAllUsersState.loading());
    final result = await _repo.getAllUsers();
    result.when(
      success: (data) {
        if (data.data.usersList.isEmpty) {
          emit(const GetAllUsersState.empty());
        } else {
          emit(GetAllUsersState.success(usersList: data.data.usersList));
        }
      },
      failure: (error) {
        emit(GetAllUsersState.error(message: error));
      },
    );
  }
}
