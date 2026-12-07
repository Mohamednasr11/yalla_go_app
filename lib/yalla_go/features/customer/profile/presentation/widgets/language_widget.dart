import 'package:flutter/material.dart';
import 'package:yalla_go_app/core/app_cubit/app_cubit.dart';
import 'package:yalla_go_app/core/common/widgets/custom_confirm_dialog.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/language_settings/app_localization.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/widgets/setting_item_widget.dart';

class LanguageWidget extends StatelessWidget {
  const LanguageWidget({
    required this.cubit, super.key,
  });

  final AppCubit cubit;

  void showLanguageDialog(BuildContext context) {
    showConfirmDialog(
      context: context,
      title: context.tr(AppKeys.languageTitle),
      content: context.tr(AppKeys.changeToTheLanguage),
      onConfirm: () {
        if (AppLocalization.of(context)!.isArabicLocale) {
          cubit.toEnglish();
        } else {
          cubit.toArabic();
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SettingItemWidget(
      title: context.tr(AppKeys.language),
      trailing: Text(
        AppLocalization.of(context)!.isArabicLocale ? 'English' : 'العربية',
        style: context.textStyleSmall.copyWith(
          color: context.color.textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
      onTap: () => showLanguageDialog(context),
    );
  }
}
