import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/service/shared_pref/prefs_keys.dart';
import 'package:yalla_go_app/core/service/shared_pref/shared_pref.dart';
import 'package:yalla_go_app/core/utils/image_resolver.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/bloc/profile_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/bloc/profile_state.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/widgets/info.dart';

class UserInfoWidget extends StatelessWidget {
  const UserInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        final userName = SharedPref().getString(PrefKeys.userName) ?? 'User';
        final userEmail =
            SharedPref().getString(PrefKeys.userEmail) ?? 'email@example.com';
        final  userAvatar = ImageResolver.resolveAvatar(
          SharedPref().getString(PrefKeys.userAvatar),
        );

        final user = UserInfo(
          name: userName,
          email: userEmail,
          imageUrl: userAvatar,
        );

        return Column(
          children: [
            SizedBox(height: 16.h),
            Info(user: user),
          ],
        );
      },
    );
  }
}
