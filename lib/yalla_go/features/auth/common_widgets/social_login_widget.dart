import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/app_assets/icons.dart';
import 'package:yalla_go_app/core/common/widgets/custom_fade_in.dart';
import 'package:yalla_go_app/core/styles/theme/my_colors.dart';
import 'package:yalla_go_app/yalla_go/features/auth/bloc/auth_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/auth/bloc/auth_event.dart';
import 'package:yalla_go_app/yalla_go/features/auth/bloc/auth_state.dart';

class SocialLoginWidget extends StatelessWidget {
  const SocialLoginWidget({super.key, this.image});

  final String? image;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final myColors = theme.extension<MyColors>()!;
    final isGoogle = image == AppIcons.google;

    return CustomFadeInRight(
      duration: 200,
      child: Material(
        color: myColors.surface.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: () {
            if (isGoogle) {
              context.read<AuthBloc>().add(AuthEvent.googleSignIn());
            }
          },
          mouseCursor: SystemMouseCursors.click,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            height: 44,
            width: 52,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: myColors.borderColor!),
            ),
            child: BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                final isLoading = state.maybeWhen(
                  googleSignInLoading: () => isGoogle,
                  orElse: () => false,
                );

                if (isLoading) {
                  return const Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.green,
                      ),
                    ),
                  );
                }

                return Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Image.asset(image!, width: 20, height: 20)],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
