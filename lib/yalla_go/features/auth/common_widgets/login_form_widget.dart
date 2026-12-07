import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/common/widgets/custom_fade_in.dart';
import 'package:yalla_go_app/core/common/widgets/custom_text_form_field.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/styles/theme/my_colors.dart';
import 'package:yalla_go_app/core/utils/app_regex.dart';
import 'package:yalla_go_app/yalla_go/features/auth/bloc/auth_bloc.dart';

class LoginFormWidget extends StatefulWidget {
  const LoginFormWidget({super.key});

  @override
  State<LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends State<LoginFormWidget> {
  bool isVisiblePass = true;
  bool rememberMe = false;
  late AuthBloc _authBloc;

  @override
  void initState() {
    super.initState();
    _authBloc = context.read<AuthBloc>();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final myColors = theme.extension<MyColors>()!;

    return Form(
      key: _authBloc.formKey,
      child: Column(
        children: [
          /// Email
          CustomFadeInRight(
            duration: 200,
            child: CustomTextFormFieldWidget(
              keyboardType: TextInputType.emailAddress,
              prefixIcon: Icon(
                Icons.email_outlined,
                size: 20,
                color: myColors.textColor.withValues(alpha: 0.6),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.tr(AppKeys.yourEmail);
                }
                if (!AppRegex.isValidEmail(_authBloc.emailController.text)) {
                  return context.tr(AppKeys.validEmail);
                }
                return null;
              },
              hintText: context.tr(AppKeys.yourEmail),
              controller: _authBloc.emailController,
            ),
          ),
          SizedBox(height: 16.h),

          /// Password
          CustomFadeInRight(
            duration: 200,
            child: CustomTextFormFieldWidget(
              prefixIcon: Icon(
                Icons.lock_outline,
                size: 20,
                color: myColors.textColor.withValues(alpha: 0.6),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.tr(AppKeys.password);
                }
                if (!AppRegex.isValidPassword(
                  _authBloc.passwordController.text,
                )) {
                  return context.tr(AppKeys.validPassword);
                }
                return null;
              },
              hintText: context.tr(AppKeys.password),
              keyboardType: TextInputType.visiblePassword,
              controller: _authBloc.passwordController,
              obscureText: isVisiblePass,
              suffixIcon: IconButton(
                onPressed: () => setState(() => isVisiblePass = !isVisiblePass),
                icon: Icon(
                  isVisiblePass
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: myColors.textColor.withValues(alpha: 0.6),
                  size: 20,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          /// Remember Me & Forgot Password
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () => setState(() => rememberMe = !rememberMe),
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 2,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: Checkbox(
                          value: rememberMe,
                          onChanged: (val) =>
                              setState(() => rememberMe = val ?? false),
                          activeColor: theme.colorScheme.primary,
                          side: BorderSide(color: myColors.borderColor!),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        context.tr(AppKeys.rememberMe),
                        style: TextStyle(
                          color: myColors.textColor,
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  context.tr(AppKeys.forgotPassword),
                  style: TextStyle(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                    decoration: TextDecoration.underline,
                    decorationColor: theme.colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
