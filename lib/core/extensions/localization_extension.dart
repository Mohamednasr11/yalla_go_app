import 'package:flutter/cupertino.dart';
import 'package:yalla_go_app/core/language_settings/app_localization.dart';
import 'package:yalla_go_app/core/styles/font/font_family_helper.dart';

extension LocalizationExtension on BuildContext {
  String tr(String key) => AppLocalization.of(this)!.translate(key);

  String get fontFamily => AppLocalization.of(this)!.isArabicLocale
      ? FontFamilyHelper.tajawalArabic
      : FontFamilyHelper.latoEnglish;
}
