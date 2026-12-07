import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/app_assets/icons.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/styles/theme/my_colors.dart';
import 'package:yalla_go_app/yalla_go/features/auth/common_widgets/create_account_widget.dart';
import 'package:yalla_go_app/yalla_go/features/auth/common_widgets/dark_and_lang_buttons_widget.dart';
import 'package:yalla_go_app/yalla_go/features/auth/common_widgets/divider_widget.dart';
import 'package:yalla_go_app/yalla_go/features/auth/common_widgets/login_button_widget.dart';
import 'package:yalla_go_app/yalla_go/features/auth/common_widgets/login_form_widget.dart';
import 'package:yalla_go_app/yalla_go/features/auth/common_widgets/social_login_widget.dart';

class LoginBodyWidget extends StatelessWidget {
  const LoginBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final myColors = theme.extension<MyColors>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        /// Dark and Language Buttons
        const DarkAndLangButtonsWidget(),

        const SizedBox(height: 28),

        /// Logo
        Center(
          child: Image.asset(
            AppIcons.logo,
            width: 80,
            height: 80,
            fit: BoxFit.contain,
          ),
        ),

        const SizedBox(height: 20),

        /// Title
        Text(
          context.tr(AppKeys.login),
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
          context.tr(AppKeys.welcome),
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: myColors.textColor.withValues(alpha: 0.6),
            fontSize: 14.sp,
          ),
        ),

        const SizedBox(height: 28),

        /// Login Form
        const LoginFormWidget(),

        const SizedBox(height: 24),

        /// Login Button
        const LoginButtonWidget(),

        const SizedBox(height: 24),

        /// Divider
        const DividerWidget(),

        const SizedBox(height: 24),

        /// Social Login
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SocialLoginWidget(
              image: AppIcons.google,
            ),
            SizedBox(width: 16),
            SocialLoginWidget(
              image: AppIcons.faceBook,
            ),
          ],
        ),

        const SizedBox(height: 16),

        /// Create Account
        const Center(
          child: CreateAccountWidget(),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
