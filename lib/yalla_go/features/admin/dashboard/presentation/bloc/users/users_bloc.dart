import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/graph_ql/api_result.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/data/repos/dashboard_repo.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/users/users_event.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/'
    'bloc/users/users_state.dart';

class UsersNumberBloc extends Bloc<UsersNumberEvent, UsersNumberState> {
  UsersNumberBloc(this._dashboardRepo)
    : super(const UsersNumberState.loading()) {
    on<GetUsersNumberEvent>(_getUsersNumber);
    on<RefreshUsersNumberEvent>(_refreshUsersNumber);
  }

  final DashboardRepo _dashboardRepo;

  FutureOr<void> _getUsersNumber(
    GetUsersNumberEvent event,
    Emitter<UsersNumberState> emit,
  ) async {
    emit(const UsersNumberState.loading());
    await _fetchUsersNumber(emit);
  }

  FutureOr<void> _refreshUsersNumber(
    RefreshUsersNumberEvent event,
    Emitter<UsersNumberState> emit,
  ) async {
    await _fetchUsersNumber(emit);
  }

  Future<void> _fetchUsersNumber(Emitter<UsersNumberState> emit) async {
    final result = await _dashboardRepo.numberOfUsers();

    result.when(
      success: (data) {
        emit(UsersNumberState.success(usersCount: data.usersListNumbers));
      },
      failure: (error) {
        emit(UsersNumberState.error(message: error));
      },
    );
  }
}
