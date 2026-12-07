import 'package:freezed_annotation/freezed_annotation.dart';

part 'users_state.freezed.dart';

@freezed
class UsersNumberState with _$UsersNumberState {
  const factory UsersNumberState.loading() = UsersNumberLoadingState;
  const factory UsersNumberState.success({required String usersCount}) =
      UsersNumberSuccessState;
  const factory UsersNumberState.error({required String message}) =
      UsersNumberErrorState;
}
