import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/service/shared_pref/prefs_keys.dart';
import 'package:yalla_go_app/core/service/shared_pref/shared_pref.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/bloc/profile_event.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/bloc/profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(const ProfileState.initial()) {
    on<LoadProfile>((event, emit) {
      emit(const ProfileState.success());
    });

    on<UpdateProfile>((event, emit) async {
      emit(const ProfileState.loading());
      try {
        if (event.name.isNotEmpty) {
          await SharedPref().setString(PrefKeys.userName, event.name);
        }
        if (event.imageUrl.isNotEmpty) {
          await SharedPref().setString(PrefKeys.userAvatar, event.imageUrl);
        }
        emit(const ProfileState.success());
      } on Exception catch (e) {
        emit(ProfileState.error(error: e.toString()));
      }
    });
  }
}
