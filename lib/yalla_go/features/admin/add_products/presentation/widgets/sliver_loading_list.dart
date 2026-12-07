import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';

Widget sliverLoadingList(BuildContext context) {
  return SliverPadding(
    padding: EdgeInsets.symmetric(horizontal: 30.w),
    sliver: SliverGrid(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 15.h,
        crossAxisSpacing: 15.w,
        childAspectRatio: 0.6,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          return LoadingShimmer(
            height: 250.h,
            width: double.infinity,
          );
        },
        childCount: 6,
      ),
    ),
  );
}
