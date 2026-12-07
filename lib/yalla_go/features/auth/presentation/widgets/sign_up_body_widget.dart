import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/styles/theme/my_colors.dart';
import 'package:yalla_go_app/yalla_go/features/auth/common_widgets/already_have_account_widget.dart';
import 'package:yalla_go_app/yalla_go/features/auth/common_widgets/dark_and_lang_buttons_widget.dart';
import 'package:yalla_go_app/yalla_go/features/auth/common_widgets/sign_up_button_widget.dart';
import 'package:yalla_go_app/yalla_go/features/auth/common_widgets/sign_up_form_widget.dart';
import 'package:yalla_go_app/yalla_go/features/auth/presentation/widgets/circle_avatar_widget.dart';

class SignUpBodyWidget extends StatelessWidget {
  const SignUpBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final myColors = theme.extension<MyColors>()!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        /// Dark and Language Buttons
        const DarkAndLangButtonsWidget(),
        const SizedBox(height: 32),

        /// Title
        Text(
          context.tr(AppKeys.signUp),
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineMedium?.copyWith(
            color: myColors.textColor,
            fontWeight: FontWeight.w900,
            fontSize: 28.sp,
          ),
        ),
        const SizedBox(height: 8),

        /// Description
        Text(
          context.tr(AppKeys.pleaseFillDetails),
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: myColors.textColor.withValues(alpha: 0.6),
            fontSize: 14.sp,
          ),
        ),
        const SizedBox(height: 40),

        /// Image Picker (Avatar)
        const Center(child: CircleAvatarWidget()),
        const SizedBox(height: 40),

        /// Sign Up Form (Email & Password)
        const SignUpFormWidget(),
        const SizedBox(height: 40),

        /// Sign Up Button
        const SignUpButtonWidget(),
        const SizedBox(height: 32),

        /// Already have an account
        const Center(child: AlreadyHaveAccountWidget()),
      ],
    );
  }
}
