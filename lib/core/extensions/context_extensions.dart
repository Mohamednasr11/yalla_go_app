import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/language_settings/app_localization.dart';
import 'package:yalla_go_app/core/styles/theme/my_colors.dart';

extension ContextExtensions on BuildContext {
  // Theme
  ThemeData get theme => Theme.of(this);
  
  // Localization
  bool get isArabic => AppLocalization.of(this)?.isArabicLocale ?? false;
  // TextStyle
  TextStyle get textStyle => Theme.of(this).textTheme.displaySmall!;

  TextStyle get textStyleBold => Theme.of(this).textTheme.bodyLarge!;

  TextStyle get textStyleMedium => Theme.of(this).textTheme.bodyMedium!;

  TextStyle get textStyleSmall => Theme.of(this).textTheme.bodyMedium!;
  // Color
  MyColors get color=>Theme.of(this).extension<MyColors>()!;

  bool get isDarkTheme => Theme.of(this).brightness == Brightness.dark;

  // Navigation
  Future<dynamic> pushNamed(String routeName)  {
    return  Navigator.pushNamed(this, routeName);
  }

  // SnackBar
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle_outline,
              color: Colors.white,
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                message,
                style: textStyleSmall.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: isError ? Colors.redAccent : color.primaryLight,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(20.w),
        elevation: 10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.r),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<dynamic> pushReplacementNamed(String routeName) async {
    await Navigator.pushReplacementNamed(this, routeName);
  }

  Future<dynamic> pushNamedAndRemoveUntil(
    String routeName,
    RoutePredicate predicate,
  ) async {
    await Navigator.pushNamedAndRemoveUntil(this, routeName, predicate);
  }

  Future<void> pop() async {
    Navigator.pop(this);
  }
}
