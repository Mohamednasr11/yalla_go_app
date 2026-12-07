part of 'bloc.dart';
@freezed
class DeleteUsersState with _$DeleteUsersState{
  const factory DeleteUsersState.initial() = Initial;
  const factory DeleteUsersState.loading({required String userId}) = Loading;
  const factory DeleteUsersState.success() = Success;
  const factory DeleteUsersState.error({required String message}) = Error;
}
