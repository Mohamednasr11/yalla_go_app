import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/styles/font/font_weights_helper.dart';

class CreateButton extends StatelessWidget {
  const CreateButton({required this.onPressed, this.label, super.key});
  final VoidCallback onPressed;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: context.color.primaryLight,
          padding: EdgeInsets.symmetric(vertical: 14.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: Text(
          label ?? context.tr(AppKeys.createNewCategory),
          style: context.textStyleBold.copyWith(
            fontWeight: FontWeightsHelper.bold,
            fontSize: 18.sp,
            color: Colors.white,
          )
        ),
      ),
    );
  }
}
