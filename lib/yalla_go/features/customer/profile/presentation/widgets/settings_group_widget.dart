import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';

class SettingsGroupWidget extends StatelessWidget {
  const SettingsGroupWidget({required this.items, this.title, super.key});

  final String? title;
  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null && title!.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(
              left: 8.w,
              right: 8.w,
              bottom: 8.h,
              top: 16.h,
            ),
            child: Text(
              title!,
              style: context.textStyleBold.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeightHelper.bold,
                color: context.color.textColor.withValues(alpha: 0.5),
              ),
            ),
          ),
        if (title == null || title!.isEmpty) SizedBox(height: 12.h),
        Container(
          decoration: BoxDecoration(
            color: context.color.mainColor,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: context.color.borderColor?.withValues(alpha: 0.5) ??
                  Colors.transparent,
            ),
          ),
          child: Column(children: items),
        ),
      ],
    );
  }
}
