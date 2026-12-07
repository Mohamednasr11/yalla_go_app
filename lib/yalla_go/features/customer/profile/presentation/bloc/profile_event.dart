import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_event.freezed.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.started() = Started;
  const factory ProfileEvent.loadProfile() = LoadProfile;
  const factory ProfileEvent.updateProfile({
    required String name,
    required String imageUrl,
  }) = UpdateProfile;
}
