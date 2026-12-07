part of 'bloc.dart';

@freezed
class GetAllUsersEvent with _$GetAllUsersEvent {
  const factory GetAllUsersEvent.started() = Started;

  const factory GetAllUsersEvent.search({required String userName}) = Search;

  const factory GetAllUsersEvent.getAllUsers() = GetAllUserEvent;
}
