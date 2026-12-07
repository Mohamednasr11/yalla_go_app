import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/app_assets/icons.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/presentation/screen/categories_screen.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_notifications/presentation/screens/notifications_screen.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_products/presentation/screen/products_screen.dart';
import 'package:yalla_go_app/yalla_go/features/admin/dashboard/presentation/dashboard_screen.dart';
import 'package:yalla_go_app/yalla_go/features/admin/drawer/widgets/admin_drawer.dart';
import 'package:yalla_go_app/yalla_go/features/admin/drawer/widgets/drawer_item_model.dart';
import 'package:yalla_go_app/yalla_go/features/admin/users/presentation/screen/users_screen.dart';

class HomeAdminScreen extends StatefulWidget {
  const HomeAdminScreen({super.key});

  @override
  State<HomeAdminScreen> createState() => _HomeAdminScreenState();
}

class _HomeAdminScreenState extends State<HomeAdminScreen> {
  int _selectedIndex = 0;

  final List<DrawerItemModel> _drawerItems = const [
    DrawerItemModel(
      iconPath: AppIcons.dashBoard,
      labelKey: AppKeys.dashboard,
      page: DashboardScreen(),
    ),
    DrawerItemModel(
      iconPath: AppIcons.category,
      labelKey: AppKeys.categories,
      page: CategoriesScreen(),
    ),
    DrawerItemModel(
      iconPath: AppIcons.products,
      labelKey: AppKeys.products,
      page: ProductsScreen(),
    ),
    DrawerItemModel(
      iconPath: AppIcons.users,
      labelKey: AppKeys.users,
      page: UsersScreen(),
    ),
    DrawerItemModel(
      iconPath: AppIcons.notification,
      labelKey: AppKeys.notifications,
      page: NotificationsScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.backGColor,
      drawer: AdminDrawer(
        items: _drawerItems,
        selectedIndex: _selectedIndex,
        onItemTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
          Navigator.pop(context);
        },
      ),
      appBar: AppBar(
        iconTheme: IconThemeData(color: context.color.textColor),
        toolbarHeight: 80.h,
        backgroundColor: context.color.backGColor,
        centerTitle: true,
        title: Padding(
          padding:  EdgeInsets.only(
            top: 20.h
          ),
          child: Text(
            context.tr(_drawerItems[_selectedIndex].labelKey),
            style: context.textStyleBold.copyWith(
              color: context.color.textColor,
              fontWeight: FontWeightHelper.bold,
              fontSize: 24.sp,
            ),
          ),
        ),
      ),
      body: _drawerItems[_selectedIndex].page,
    );
  }
}
