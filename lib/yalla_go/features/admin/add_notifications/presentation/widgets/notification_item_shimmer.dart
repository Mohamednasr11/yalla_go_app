import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';

class NotificationItemShimmer extends StatelessWidget {
  const NotificationItemShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: context.color.mainColor,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(
          color: context.color.borderColor?.withValues(alpha: 0.2) ??
              Colors.grey.withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Title Shimmer
              LoadingShimmer(
                height: 16.h,
                width: 120.w,
                borderRadius: 4.r,
              ),
              // Time Shimmer
              LoadingShimmer(
                height: 12.h,
                width: 40.w,
                borderRadius: 4.r,
              ),
            ],
          ),
          SizedBox(height: 12.h),
          // Body Shimmer Line 1
          LoadingShimmer(
            height: 12.h,
            width: double.infinity,
            borderRadius: 4.r,
          ),
          SizedBox(height: 6.h),
          // Body Shimmer Line 2
          LoadingShimmer(
            height: 12.h,
            width: 180.w,
            borderRadius: 4.r,
          ),
        ],
      ),
    );
  }
}
