import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';

class AddText extends StatelessWidget {
  const AddText({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Text(
          textAlign: TextAlign.center,
          context.tr(AppKeys.add),
          style: context.textStyleMedium.copyWith(
            color: context.color.textColor,
            fontSize: 18.sp,
            fontWeight: FontWeightHelper.medium,
          ),
        ),
      ),
    );
  }
}
