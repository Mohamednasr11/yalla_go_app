import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/routing/app_routes.dart';

class UserInfo {
  UserInfo({required this.email, required this.imageUrl, required this.name});

  final String name;
  final String imageUrl;
  final String email;
}

class Info extends StatelessWidget {
  const Info({required this.user, super.key});

  final UserInfo user;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 8.h),
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      width: double.infinity,
      decoration: BoxDecoration(
        color:
            context.color.navBarColor?.withValues(alpha: 0.5) ??
            context.color.mainColor.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: context.color.borderColor ?? Colors.transparent,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 65.w,
            height: 65.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.color.primaryLight.withValues(alpha: 0.2),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(35.r),
              child: user.imageUrl.startsWith('http')
                  ? Image.network(
                      user.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Icon(
                        Icons.person,
                        size: 35.sp,
                        color: context.color.primaryLight,
                      ),
                    )
                  : Image.asset(
                      user.imageUrl,
                      fit: BoxFit.cover,
                    ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  user.name,
                  style: context.textStyleBold.copyWith(
                    fontSize: 18.sp,
                    color: context.color.textColor,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  user.email,
                  style: context.textStyleSmall.copyWith(
                    fontSize: 14.sp,
                    color: context.color.textColor.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              // Edit Info Widget
              Navigator.pushNamed(context, AppRoutes.editInfo);
            },
            child: Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14.sp,
              color: context.color.textColor.withValues(alpha: 0.3),
            ),
          ),
          SizedBox(width: 8.w),
        ],
      ),
    );
  }
}
