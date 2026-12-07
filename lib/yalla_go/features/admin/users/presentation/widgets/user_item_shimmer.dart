import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';

class UserItemShimmer extends StatelessWidget {
  const UserItemShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: context.color.mainColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.color.borderColor?.withValues(alpha: 0.2) ??
              Colors.grey.withValues(alpha: 0.1),
        ),
      ),
      child: Row(
        children: [
          // Shimmer for Delete Action
          LoadingShimmer(
            height: 36.w,
            width: 36.w,
            borderRadius: 18.r,
          ),

          SizedBox(width: 12.w),

          // Shimmer for ID Badge
          LoadingShimmer(
            height: 24.h,
            width: 40.w,
            borderRadius: 8.r,
          ),

          SizedBox(width: 12.w),

          // Shimmer for Info (Name & Email)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LoadingShimmer(
                  height: 14.h,
                  width: 100.w,
                  borderRadius: 4.r,
                ),
                SizedBox(height: 8.h),
                LoadingShimmer(
                  height: 12.h,
                  width: 150.w,
                  borderRadius: 4.r,
                ),
              ],
            ),
          ),

          SizedBox(width: 8.w),

          // Shimmer for Avatar
          LoadingShimmer(
            height: 42.w,
            width: 42.w,
            borderRadius: 21.r,
          ),
        ],
      ),
    );
  }
}
