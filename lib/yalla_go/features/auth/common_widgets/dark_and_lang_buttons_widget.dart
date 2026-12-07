import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/core/app_cubit/app_cubit.dart';
import 'package:yalla_go_app/core/language_settings/app_localization.dart';
import 'package:yalla_go_app/core/styles/theme/my_colors.dart';

class DarkAndLangButtonsWidget extends StatelessWidget {
  const DarkAndLangButtonsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final myColors = theme.extension<MyColors>()!;
    final cubit = context.read<AppCubit>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Theme Toggle
        IconButton(
          onPressed: cubit.toggleTheme,
          icon: Icon(
            cubit.state.themeMode == ThemeMode.dark
                ? Icons.light_mode_outlined
                : Icons.dark_mode_outlined,
            color: theme.colorScheme.primary,
            size: 20,
          ),
          style: IconButton.styleFrom(
            backgroundColor: myColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: myColors.borderColor!),
            ),
            padding: const EdgeInsets.all(12),
          ),
        ),

        // Language Toggle
        TextButton.icon(
          onPressed: () {
            if (AppLocalization.of(context)!.isArabicLocale) {
              cubit.toEnglish();
            } else {
              cubit.toArabic();
            }
          },
          icon: Icon(
            Icons.language_rounded,
            size: 18,
            color: theme.colorScheme.primary,
          ),
          label: Text(
            AppLocalization.of(context)!.isArabicLocale ? 'English' : 'العربية',
            style: TextStyle(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          style: TextButton.styleFrom(
            backgroundColor: myColors.surface,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: myColors.borderColor!),
            ),
          ),
        ),
      ],
    );
  }
}
