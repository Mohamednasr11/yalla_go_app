import 'package:freezed_annotation/freezed_annotation.dart';

part 'users_event.freezed.dart';

@freezed
class UsersNumberEvent with _$UsersNumberEvent {
  const factory UsersNumberEvent.started() = _Started;
  const factory UsersNumberEvent.getUsersNumber() = GetUsersNumberEvent;
  const factory UsersNumberEvent.refreshUsersNumber() = RefreshUsersNumberEvent;
}
