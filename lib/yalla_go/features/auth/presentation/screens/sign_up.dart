import 'package:flutter/material.dart';
import 'package:yalla_go_app/core/app_assets/images.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/responsive_layout/Adaptive/responsive_auth_shell.dart';
import 'package:yalla_go_app/yalla_go/features/auth/presentation/widgets/sign_up_body_widget.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveAuthShell(
      backgroundColor: context.color.backGColor,
      brandingImage: AppImages.signBg,
      child: const SignUpBodyWidget(),
    );
  }
}
