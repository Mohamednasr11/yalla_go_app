import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.backGColor,
      appBar: AppBar(
        backgroundColor: context.color.backGColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          context.tr(AppKeys.orders),
          style: context.textStyleBold.copyWith(
            fontSize: 20.sp,
            color: context.color.textColor,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              size: 100.sp,
              color: context.color.textColor.withValues(alpha: 0.2),
            ),
            SizedBox(height: 16.h),
            Text(
              'No Orders Yet', // Can be localized later
              style: context.textStyleBold.copyWith(
                fontSize: 18.sp,
                color: context.color.textColor.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
