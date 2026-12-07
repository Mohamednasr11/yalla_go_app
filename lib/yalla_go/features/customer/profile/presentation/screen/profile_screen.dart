import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/app_cubit/app_cubit.dart';
import 'package:yalla_go_app/core/common/widgets/custom_confirm_dialog.dart';
import 'package:yalla_go_app/core/common/widgets/custom_fade_in.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/notifications/push_notifications.dart';
import 'package:yalla_go_app/core/service/di/service_locator.dart';
import 'package:yalla_go_app/yalla_go/features/auth/bloc/auth_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/auth/bloc/auth_event.dart';
import 'package:yalla_go_app/yalla_go/features/auth/bloc/auth_state.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/widgets/build_version.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/widgets/language_widget.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/widgets/setting_item_widget.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/widgets/settings_group_widget.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/widgets/social_accounts.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/widgets/user_info_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AppCubit>();

    return BlocProvider<AuthBloc>(
      create: (context) => sl<AuthBloc>(),
      child: Scaffold(
        backgroundColor: context.color.backGColor,
        body: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            // Navigation is now handled globally by AppLogout
          },
          child: Builder(
            builder: (context) {
              return CustomFadeInLeft(
                duration: 500,
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    // 1. Sliver AppBar
                    SliverAppBar(
                      backgroundColor: context.color.backGColor,
                      pinned: true,
                      elevation: 0,
                      centerTitle: true,
                      automaticallyImplyLeading: false,
                      title: Text(
                        context.tr(AppKeys.profile),
                        style: context.textStyleBold.copyWith(
                          fontSize: 20.sp,
                          color: context.color.textColor,
                        ),
                      ),
                    ),

                    // 2. User Information
                    const SliverToBoxAdapter(child: UserInfoWidget()),

                    // 3. Settings List
                    SliverPadding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          // General Group
                          SettingsGroupWidget(
                            title: context.tr(AppKeys.general),
                            items: [
                              SettingItemWidget(
                                title: context.tr(AppKeys.language),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      context
                                                  .read<AppCubit>()
                                                  .state
                                                  .locale
                                                  .languageCode ==
                                              'ar'
                                          ? 'العربية'
                                          : 'English',
                                      style: context.textStyleSmall.copyWith(
                                        color: context.color.textColor,
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      color: context.color.textColor.withValues(
                                        alpha: 0.3,
                                      ),
                                      size: 14.sp,
                                    ),
                                  ],
                                ),
                                onTap: () => LanguageWidget(
                                  cubit: cubit,
                                ).showLanguageDialog(context),
                              ),
                              Divider(
                                height: 1,
                                color: context.color.borderColor?.withValues(
                                  alpha: 0.5,
                                ),
                              ),
                              SettingItemWidget(
                                title: context.tr(AppKeys.darkMode),
                                trailing: Switch(
                                  value:
                                      context
                                          .read<AppCubit>()
                                          .state
                                          .themeMode ==
                                      ThemeMode.dark,
                                  onChanged: (value) =>
                                      context.read<AppCubit>().toggleTheme(),
                                  activeThumbColor: context.color.primaryLight,
                                ),
                              ),
                            ],
                          ),

                          // Notifications Group
                          SettingsGroupWidget(
                            title: context.tr(AppKeys.notifications),
                            items: [
                              ValueListenableBuilder<bool>(
                                valueListenable: PushNotifications.isSubscribed,
                                builder: (context, isSubscribed, _) {
                                  return SettingItemWidget(
                                    title: context.tr(
                                      AppKeys.pushNotifications,
                                    ),
                                    trailing: Switch(
                                      value: isSubscribed,
                                      onChanged: (value) async {
                                        await PushNotifications
                                            .controlForSubscribe();
                                      },
                                      activeThumbColor: Colors.green,
                                    ),
                                  );
                                },
                              ),
                              Divider(
                                height: 1,
                                color: context.color.borderColor?.withValues(
                                  alpha: 0.5,
                                ),
                              ),
                              SettingItemWidget(
                                title: context.tr(AppKeys.emailAlerts),
                                trailing: Switch(
                                  value: false,
                                  onChanged: (value) {},
                                  activeThumbColor: Colors.green,
                                ),
                              ),
                            ],
                          ),

                          // Help & Support Group
                          SettingsGroupWidget(
                            title: context.tr(AppKeys.helpAndSupport),
                            items: [
                              SettingItemWidget(
                                title: context.tr(AppKeys.contactUs),
                              ),
                              Divider(
                                height: 1,
                                color: context.color.borderColor?.withValues(
                                  alpha: 0.5,
                                ),
                              ),
                              SettingItemWidget(
                                title: context.tr(AppKeys.privacyPolicy),
                              ),
                            ],
                          ),

                          // About Group
                          SettingsGroupWidget(
                            title: context.tr(AppKeys.about),
                            items: [
                              SettingItemWidget(
                                title: context.tr(AppKeys.buildVersion),
                                trailing: const BuildVersion(),
                              ),
                            ],
                          ),

                          const SocialAccountsWidget(),

                          SizedBox(height: 20.h),
                          SettingItemWidget(
                            onTap: () {
                              showConfirmDialog(
                                context: context,
                                title: context.tr(AppKeys.logOut),
                                content: context.tr(AppKeys.logOutFromApp),
                                onConfirm: () {
                                  context.read<AuthBloc>().add(
                                    AuthEvent.logout(),
                                  );
                                },
                              );
                            },
                            icon: Icons.logout_rounded,
                            title: context.tr(AppKeys.logOut),
                            titleColor: Colors.red,
                          ),

                          SizedBox(height: 120.h),
                        ]),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
