import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';

class DashboardCard extends StatelessWidget {
  const DashboardCard({
    required this.title,
    required this.count,
    required this.icon,
    required this.color,
    required this.isLoading,
    super.key,
  });

  final String title;
  final String count;
  final String icon;
  final Color color;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130.h,
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: context.color.mainColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: context.color.textColor.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: context.textStyleBold.copyWith(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    color: context.color.textColor,
                  ),
                ),
                SizedBox(height: 12.h),
                if (isLoading)
                  LoadingShimmer(
                    height: 30.h,
                    width: 60.w,
                  )
                else
                  Text(
                    count,
                    style: context.textStyleMedium.copyWith(
                      fontSize: 26.sp,
                      color: context.color.textColor,
                      fontWeight: FontWeightHelper.bold
                    ),
                  ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(15),
            ),
            child: SvgPicture.asset(
              icon,
              height: 50.h,
              width: 50.w,
              colorFilter: ColorFilter.mode(
                color,
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
