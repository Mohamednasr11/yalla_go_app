import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/yalla_go/features/customer/riverpod/bottom_nav_riverpod.dart';

class HomeSearchBar extends ConsumerWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: GestureDetector(
        onTap: () {
          ref
              .read<BottomRiverPod>(navProvider.notifier)
              .updateIndexChange(1);
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: context.color.mainColor,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color:
                  context.color.borderColor?.withValues(alpha: 0.5) ??
                  Colors.grey,
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.search,
                color: context.color.textColor.withValues(alpha: 0.5),
              ),
              SizedBox(width: 12.w),
              Text(
                context.tr(AppKeys.searchForProduct),
                style: context.textStyleSmall.copyWith(
                  color: context.color.textColor.withValues(alpha: 0.5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
