import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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

class LoginButtonWidget extends StatelessWidget {
  const LoginButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomFadeInRight(
      duration: 200,
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) async {
          await state.whenOrNull(
            success: (userRole) async {
              _onSuccess(context, userRole);
            },
            googleSignInSuccess: (userRole) async {
              _onSuccess(context, userRole);
            },
            error: (errorMessage) {
              _onError(context, errorMessage);
            },
            googleSignInError: (errorMessage) {
              _onError(context, errorMessage);
            },
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            loading: _loadingButton,
            orElse: () {
              return CustomLinearButtonsWidget(
                onPressed: () {
                  _validateToLogin(context);
                },
                height: 52.h,
                width: double.infinity,
                child: Text(
                  context.tr(AppKeys.login),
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

  void _validateToLogin(BuildContext context) {
    if (context.read<AuthBloc>().formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(AuthEvent.login());
    }
  }

  void _onSuccess(BuildContext context, String userRole) {
    ShowToast.showToastSuccessTop(
      context: context,
      message: context.tr(AppKeys.loggedSuccessfully),
    );
    if (userRole == 'admin') {
      context.pushNamedAndRemoveUntil(
        AppRoutes.admin,
        (route) => false,
      );
    } else {
      context.pushNamedAndRemoveUntil(
        AppRoutes.customer,
        (route) => false,
      );
    }
  }

  void _onError(BuildContext context, String errorMessage) {
    ShowToast.showToastErrorTop(
      context: context,
      message: context.tr(errorMessage),
    );
  }

  Widget _loadingButton() {
    return CustomLinearButtonsWidget(
      onPressed: () {},
      height: 56.h,
      width: double.infinity,
      child: const CircularProgressIndicator(color: Colors.white),
    );
  }
}
