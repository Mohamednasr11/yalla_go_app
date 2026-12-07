import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/common/widgets/custom_fade_in.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/styles/font/font_weights_helper.dart';

class HeaderDrawerWidget extends StatelessWidget {
  const HeaderDrawerWidget({
    required this.adminEmail,
    required this.avatarUrl,
    required this.adminName,
    super.key,
  });

  final String adminName;
  final String adminEmail;
  final String avatarUrl;

  @override
  Widget build(BuildContext context) {
    return CustomFadeInDown(
      duration: 400,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 16.h,
          horizontal: 16.w,
        ),
        child: Row(
          children: [
            Container(
              width: 56.w,
              height: 56.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.color.primaryLight,
                image: avatarUrl.isNotEmpty
                    ? DecorationImage(
                        image: NetworkImage(avatarUrl),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: Center(
                child: Text(
                  adminName[0].toUpperCase(),
                  style: context.textStyleBold.copyWith(
                    color: Colors.white,
                    fontSize: 24.sp,
                    fontWeight: FontWeightsHelper.bold,
                  ),
                ),
              ),
            ),

            SizedBox(width: 14.w),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    adminName,
                    style: context.textStyleBold.copyWith(
                      color: context.color.textColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeightsHelper.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),

                  SizedBox(height: 4.h),

                  Text(
                    adminEmail,
                    style: context.textStyleSmall.copyWith(
                      color: context.color.textColor.withValues(alpha: 0.6),
                      fontSize: 12.sp,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
