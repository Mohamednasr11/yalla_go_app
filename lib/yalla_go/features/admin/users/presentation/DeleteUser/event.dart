part of 'bloc.dart';

@freezed
class DeleteUsersEvent with _$DeleteUsersEvent {
  const factory DeleteUsersEvent.started() = _Started;

  const factory DeleteUsersEvent.deleteUser({required String userId}) =
      DeleteUserEvent;
}
