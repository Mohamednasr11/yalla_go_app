import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';

class SettingItemWidget extends StatelessWidget {
  const SettingItemWidget({
    required this.title,
    this.icon,
    this.onTap,
    this.trailing,
    this.titleColor,
    super.key,
  });

  final IconData? icon;
  final String title;
  final VoidCallback? onTap;
  final Widget? trailing;
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: ListTile(
        onTap: onTap,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
        leading: icon != null
            ? Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.red, size: 18.sp),
              )
            : null,
        title: Text(
          title,
          style: context.textStyleMedium.copyWith(
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
            color: titleColor ?? context.color.textColor,
          ),
        ),
        trailing:
            trailing ??
            Icon(
              Icons.arrow_forward_ios,
              color: (titleColor ?? context.color.textColor).withValues(
                alpha: 0.3,
              ),
              size: 14.sp,
            ),
      ),
    );
  }
}
