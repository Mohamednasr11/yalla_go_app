import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive_ce/hive.dart';
import 'package:yalla_go_app/core/app_assets/icons.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/routing/app_routes.dart';
import 'package:yalla_go_app/core/service/shared_pref/prefs_keys.dart';
import 'package:yalla_go_app/core/service/shared_pref/shared_pref.dart';
import 'package:yalla_go_app/core/utils/image_resolver.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/presentation/NotificationsBloc/bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/presentation/bloc/cart_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/presentation/bloc/cart_state.dart';
import 'package:yalla_go_app/yalla_go/features/customer/cart/presentation/screen/cart_screen.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/bloc/profile_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/bloc/profile_state.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/widgets/info.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget({this.user, super.key});

  final UserInfo? user;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        final userName = SharedPref().getString(PrefKeys.userName) ?? 'User';
        final userEmail =
            SharedPref().getString(PrefKeys.userEmail) ?? 'email@example.com';
        final userAvatar = ImageResolver.resolveAvatar(
          SharedPref().getString(PrefKeys.userAvatar),
        );

        return Padding(
          padding: EdgeInsetsDirectional.only(
            top: 24.h,
            start: 16.w,
            end: 16.w,
            bottom: 16.h,
          ),
          child: Row(
            children: [
              Container(
                width: 44.w,
                height: 44.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.color.primaryLight.withValues(alpha: 0.2),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22.r),
                  child: userAvatar.startsWith('http')
                      ? Image.network(
                          userAvatar,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Icon(
                            Icons.person,
                            size: 24.sp,
                            color: context.color.primaryLight,
                          ),
                        )
                      : Image.asset(
                          userAvatar,
                          fit: BoxFit.cover,
                        ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${context.tr(AppKeys.welcomeUser)}$userName',
                      style: context.textStyleBold.copyWith(
                        fontSize: 16.sp,
                        color: context.color.textColor,
                        fontWeight: FontWeightHelper.bold,
                      ),
                    ),
                    Text(
                      userEmail,
                      style: context.textStyleSmall.copyWith(
                        fontSize: 12.sp,
                        color: context.color.textColor.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) => const CartScreen(),
                    ),
                  );
                },
                icon: BlocBuilder<CartBloc, CartState>(
                  builder: (context, state) {
                    final count = state is CartLoaded ? state.count : 0;
                    return Stack(
                      children: [
                        SvgPicture.asset(
                          AppIcons.orders,
                          colorFilter: ColorFilter.mode(
                            context.color.textColor,
                            BlendMode.srcIn,
                          ),
                        ),
                        if (count > 0)
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              constraints: BoxConstraints(
                                minWidth: 14.w,
                                minHeight: 14.w,
                              ),
                              child: Text(
                                '$count',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 8.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.customerNotifications);
                },
                icon: BlocBuilder<NotificationsBloc, NotificationsState>(
                  builder: (context, state) {
                    final count = state.maybeWhen(
                      success: (list) {
                        final unreadBox =
                            Hive.box<String>('unread_notifications');
                        return list
                            .where((n) => unreadBox.containsKey(n.id))
                            .length;
                      },
                      orElse: () => 0,
                    );
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        SvgPicture.asset(
                          AppIcons.notification,
                          colorFilter: ColorFilter.mode(
                            context.color.textColor,
                            BlendMode.srcIn,
                          ),
                        ),
                        if (count > 0)
                          Positioned(
                            right: -2,
                            top: -2,
                            child: Container(
                              padding: EdgeInsets.all(2.w),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: context.color.backGColor!,
                                  width: 1.5,
                                ),
                              ),
                              constraints: BoxConstraints(
                                minWidth: 16.w,
                                minHeight: 16.w,
                              ),
                              child: Center(
                                child: Text(
                                  count > 9 ? '9+' : '$count',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 8.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
