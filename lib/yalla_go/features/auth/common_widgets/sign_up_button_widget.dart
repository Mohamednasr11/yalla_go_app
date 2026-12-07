import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/app_cubit/UploadImage/cubit/upload_image_cubit.dart';
import 'package:yalla_go_app/core/common/toast/show_toast.dart';
import 'package:yalla_go_app/core/common/widgets/custom_fade_in.dart';
import 'package:yalla_go_app/core/common/widgets/custom_linear_buttons_widget.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/routing/app_routes.dart';
import 'package:yalla_go_app/yalla_go/features/auth/bloc/auth_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/auth/bloc/auth_event.dart';
import 'package:yalla_go_app/yalla_go/features/auth/bloc/auth_state.dart';

class SignUpButtonWidget extends StatelessWidget {
  const SignUpButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomFadeInRight(
      duration: 200,
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) async {
          await state.whenOrNull(
            success: (userRole) async {
              ShowToast.showToastSuccessTop(
                context: context,
                message: context.tr(AppKeys.signUpSuccessfully),
              );
              await context.pushNamedAndRemoveUntil(
                AppRoutes.login,
                (route) => false,
              );
            },
            error: (errorMessage) {
              ShowToast.showToastErrorTop(
                context: context,
                message: context.tr(errorMessage),
              );
            },
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            loading: () {
              return CustomLinearButtonsWidget(
                onPressed: () {},
                height: 56.h,
                width: double.infinity,
                child: const CircularProgressIndicator(color: Colors.white),
              );
            },
            orElse: () {
              return CustomLinearButtonsWidget(
                onPressed: () {
                  _validateToSignUp(context);
                },
                height: 52.h,
                width: double.infinity,
                child: Text(
                  context.tr(AppKeys.createAccount),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _validateToSignUp(BuildContext context) {
    final authBloc = context.read<AuthBloc>();
    final imageUrl = context.read<UploadImageCubit>().imageUrl;
    if (authBloc.formKey.currentState!.validate()) {
      if (imageUrl.isEmpty) {
        ShowToast.showToastErrorTop(
          context: context,
          message: context.tr(AppKeys.validPickImage),
        );
        return;
      }
      context.read<AuthBloc>().add(AuthEvent.signUp(imageUrl: imageUrl));
    }
  }
}
