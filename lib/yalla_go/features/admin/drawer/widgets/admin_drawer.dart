import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/routing/app_routes.dart';
import 'package:yalla_go_app/core/service/shared_pref/prefs_keys.dart';
import 'package:yalla_go_app/core/service/shared_pref/shared_pref.dart';
import 'package:yalla_go_app/yalla_go/features/admin/drawer/widgets/drawer_item_model.dart';
import 'package:yalla_go_app/yalla_go/features/admin/drawer/widgets/drawer_menu_item.dart';
import 'package:yalla_go_app/yalla_go/features/admin/drawer/widgets/header_drawer_widget.dart';
import 'package:yalla_go_app/yalla_go/features/admin/drawer/widgets/logout_button_widget.dart';
import 'package:yalla_go_app/yalla_go/features/auth/bloc/auth_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/auth/bloc/auth_event.dart';
import 'package:yalla_go_app/yalla_go/features/auth/common_widgets/dark_and_lang_buttons_widget.dart';

class AdminDrawer extends StatelessWidget {
  const AdminDrawer({
    required this.items,
    required this.selectedIndex,
    required this.onItemTap,
    super.key,
  });

  final List<DrawerItemModel> items;
  final int selectedIndex;
  final ValueChanged<int> onItemTap;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Container(
      width: 280.w,
      height: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: context.color.backGColor,
        borderRadius: BorderRadius.only(
          topRight: isRtl ? Radius.zero : const Radius.circular(20),
          bottomRight: isRtl ? Radius.zero : const Radius.circular(20),
          topLeft: isRtl ? const Radius.circular(20) : Radius.zero,
          bottomLeft: isRtl ? const Radius.circular(20) : Radius.zero,
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header Drawer
            HeaderDrawerWidget(
              adminName: SharedPref().getString(PrefKeys.userName) ?? 'Admin',
              adminEmail: SharedPref().getString(PrefKeys.userEmail) ?? '',
              avatarUrl: SharedPref().getString(PrefKeys.userAvatar) ?? '',
            ),
            SizedBox(height: 12.h),
            const Divider(thickness: 1),
            SizedBox(height: 16.h),

            /// Menu Items
            Expanded(child: _buildMenuItems()),

            /// Dark and Lang Buttons
            const DarkAndLangButtonsWidget(),
            SizedBox(height: 16.h),

            /// Bottom Logout
            const Divider(),
            LogoutButtonWidget(
              onTap: () async {
                context.read<AuthBloc>().add( AuthEvent.logout());
                await context.pushNamedAndRemoveUntil(
                  AppRoutes.login,
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItems() {
    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: items.length,
      separatorBuilder: (_, index) => SizedBox(height: 8.h),
      itemBuilder: (context, index) {
        return DrawerMenuItem(
          item: items[index],
          isSelected: index == selectedIndex,
          onTap: () => onItemTap(index),
        );
      },
    );
  }
}
