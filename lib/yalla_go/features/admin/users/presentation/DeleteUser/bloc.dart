import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/data/repos/get_all_users_repo.dart';

part 'event.dart';

part 'state.dart';

part 'bloc.freezed.dart';

class DeleteUsersBloc extends Bloc<DeleteUsersEvent, DeleteUsersState> {
  DeleteUsersBloc(this._repo) : super(const DeleteUsersState.initial()) {
    on<DeleteUserEvent>(_deleteUser);
  }

  final GetAllUsersRepo _repo;

  FutureOr<void> _deleteUser(
    DeleteUserEvent event,
    Emitter<DeleteUsersState> emit,
  ) async {
    emit(DeleteUsersState.loading(userId: event.userId));
    final result = await _repo.deleteUser(event.userId);
    result.when(
      success: (data) {
        emit(const DeleteUsersState.success());
      },
      failure: (error) {
        emit(DeleteUsersState.error(message: error));
      },
    );
  }
}
