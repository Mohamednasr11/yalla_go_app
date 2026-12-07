import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/common/widgets/text_button.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/utils/app_info.dart';

class BuildVersion extends StatelessWidget {
  const BuildVersion({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: AppInfo.getAppVersion(context),
      builder: (context, snapShot) {
        if (snapShot.hasData) {
          return TextWidget(
            text: snapShot.data.toString(),
            theme: context.textStyleSmall.copyWith(
              color: context.color.textColor.withValues(alpha: 0.5),
              fontSize: 12.sp,
              fontWeight: FontWeightHelper.medium,
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
