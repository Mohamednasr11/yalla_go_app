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

class SignUpFormWidget extends StatefulWidget {
  const SignUpFormWidget({super.key});

  @override
  State<SignUpFormWidget> createState() => _SignUpFormWidgetState();
}

class _SignUpFormWidgetState extends State<SignUpFormWidget> {
  bool isVisiblePass = true;
  bool isVisibleConfirmPass = true;
  bool agreeToTerms = false;
  late AuthBloc _authBloc;

  @override
  void initState() {
    _authBloc = context.read<AuthBloc>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final myColors = theme.extension<MyColors>()!;

    return Form(
      key: _authBloc.formKey,
      child: Column(
        children: [
          /// Full Name
          CustomFadeInRight(
            duration: 200,
            child: CustomTextFormFieldWidget(
              controller: _authBloc.nameController,
              prefixIcon: Icon(
                Icons.person_outline,
                size: 20,
                color: myColors.textColor.withValues(alpha: 0.6),
              ),
              hintText: context.tr(AppKeys.fullName),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.tr(AppKeys.fullName);
                }
                return null;
              },
            ),
          ),
          SizedBox(height: 16.h),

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
                if (!AppRegex.isValidEmail(value)) {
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
                if (!AppRegex.isValidPassword(value)) {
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
          SizedBox(height: 16.h),

          /// Confirm Password
          CustomFadeInRight(
            duration: 200,
            child: CustomTextFormFieldWidget(
              prefixIcon: Icon(
                Icons.lock_reset_outlined,
                size: 20,
                color: myColors.textColor.withValues(alpha: 0.6),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return context.tr(AppKeys.confirmPassword);
                }
                if (value != _authBloc.passwordController.text) {
                  return context.tr(AppKeys.passwordsDoNotMatch);
                }
                return null;
              },
              hintText: context.tr(AppKeys.confirmPassword),
              keyboardType: TextInputType.visiblePassword,
              controller: _authBloc.confirmPasswordController,
              obscureText: isVisibleConfirmPass,
              suffixIcon: IconButton(
                onPressed: () => setState(
                  () => isVisibleConfirmPass = !isVisibleConfirmPass,
                ),
                icon: Icon(
                  isVisibleConfirmPass
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: myColors.textColor.withValues(alpha: 0.6),
                  size: 20,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          /// Terms & Privacy Checkbox
          CustomFadeInRight(
            duration: 200,
            child: Row(
              children: [
                Checkbox(
                  value: agreeToTerms,
                  onChanged: (val) =>
                      setState(() => agreeToTerms = val ?? false),
                  activeColor: theme.colorScheme.primary,
                  side: BorderSide(color: myColors.borderColor!),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      text: context.tr(AppKeys.iAgreeTo),
                      style: TextStyle(
                        color: myColors.textColor,
                        fontSize: 13.sp,
                      ),
                      children: [
                        TextSpan(
                          text: context.tr(AppKeys.termsOfService),
                          style: TextStyle(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(text: context.tr(AppKeys.and)),
                        TextSpan(
                          text: context.tr(AppKeys.privacyPolicy),
                          style: TextStyle(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
