part of 'bloc.dart';

@freezed
class GetAllUsersState with _$GetAllUsersState {
  const factory GetAllUsersState.loading() = Loading;

  const factory GetAllUsersState.success({
    required List<GetAllUsersModel> usersList,
  }) = Success;

  const factory GetAllUsersState.empty() = EmptyState;

  const factory GetAllUsersState.search({
    required List<GetAllUsersModel> usersList,
  }) = SearchForUsers;

  const factory GetAllUsersState.error({required String message}) = Error;
}
