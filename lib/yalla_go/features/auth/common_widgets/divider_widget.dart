import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/common/widgets/custom_fade_in.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/styles/theme/my_colors.dart';

class DividerWidget extends StatelessWidget {
  const DividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final myColors = theme.extension<MyColors>()!;

    return CustomFadeInRight(
      duration: 200,
      child: Row(
        children: [
          Expanded(
            child: Divider(
              color: myColors.borderColor,
              thickness: 1,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Text(
              context.tr(AppKeys.continueWith),
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 14.sp,
                color: myColors.textColor.withValues(alpha: 0.6),
              ),
            ),
          ),
          Expanded(
            child: Divider(
              color: myColors.borderColor,
              thickness: 1,
            ),
          ),
        ],
      ),
    );
  }
}
