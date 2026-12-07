import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yalla_go_app/core/app_assets/icons.dart';
import 'package:yalla_go_app/core/common/widgets/custom_fade_in.dart';
import 'package:yalla_go_app/core/common/widgets/text_button.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';

class LogoutButtonWidget extends StatelessWidget {
  const LogoutButtonWidget({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return CustomFadeInUp(
      duration: 400,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
          child: Row(
            children: [
              SvgPicture.asset(
                AppIcons.userLogout,
                width: 24.sp,
                height: 24.sp,
                colorFilter: const ColorFilter.mode(
                  Colors.redAccent,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(width: 12.w),
              TextWidget(
                text: context.tr(AppKeys.logOut),
                theme: context.textStyleBold.copyWith(
                  color: Colors.redAccent,
                  fontSize: 16.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
