import 'package:flutter/material.dart';
import 'package:yalla_go_app/core/styles/font/font_family_helper.dart';
import 'package:yalla_go_app/core/styles/theme/my_colors.dart';

ThemeData themeDark(String langCode) {
  final isArabic = langCode == 'ar';
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: MyColors.dark.backGColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF16A344),
      primary: const Color(0xFF16A344),
      secondary: const Color(0xFFFFD54D),
      brightness: Brightness.dark,
      surface: MyColors.dark.surface,
    ),
    extensions: const <ThemeExtension<dynamic>>[MyColors.dark],
    fontFamily: FontFamilyHelper.localizedFontFamily(langCode),
    textTheme: _buildTextTheme(isArabic, Colors.white),
  );
}

ThemeData themeLight(String langCode) {
  final isArabic = langCode == 'ar';
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: MyColors.light.backGColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF16A344),
      primary: const Color(0xFF16A344),
      secondary: const Color(0xFFFFD54D),
      surface: MyColors.light.surface,
    ),
    extensions: const <ThemeExtension<dynamic>>[MyColors.light],
    fontFamily: FontFamilyHelper.localizedFontFamily(langCode),
    textTheme: _buildTextTheme(isArabic, const Color(0xFF1F2937)),
  );
}

TextTheme _buildTextTheme(bool isArabic, Color textColor) {
  final height = isArabic ? 1.5 : 1.2;
  return TextTheme(
    displayLarge: TextStyle(height: height, color: textColor),
    displayMedium: TextStyle(height: height, color: textColor),
    displaySmall: TextStyle(height: height, color: textColor),
    headlineLarge: TextStyle(height: height, color: textColor),
    headlineMedium: TextStyle(height: height, color: textColor),
    headlineSmall: TextStyle(height: height, color: textColor),
    titleLarge: TextStyle(height: height, color: textColor),
    titleMedium: TextStyle(height: height, color: textColor),
    titleSmall: TextStyle(height: height, color: textColor),
    bodyLarge: TextStyle(height: height, color: textColor),
    bodyMedium: TextStyle(height: height, color: textColor),
    bodySmall: TextStyle(height: height, color: textColor),
    labelLarge: TextStyle(height: height, color: textColor),
    labelMedium: TextStyle(height: height, color: textColor),
    labelSmall: TextStyle(height: height, color: textColor),
  );
}
