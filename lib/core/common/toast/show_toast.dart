import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';

class ShowToast {
  static void showToastErrorTop({
    required String message,
    required BuildContext context,
    int? seconds,
  }) =>
      _showFToast(
        message: message,
        context: context,
        backgroundColor: Colors.red,
        seconds: seconds,
      );

  static void showToastSuccessTop({
    required String message,
    required BuildContext context,
    int? seconds,
  }) =>
      _showFToast(
        message: message,
        context: context,
        backgroundColor: context.color.primaryLight,
        seconds: seconds,
      );

  static void _showFToast({
    required String message,
    required BuildContext context,
    required Color backgroundColor,
    int? seconds,
  }) {
    final _ = FToast()
    ..init(context)
    ..showToast(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
        margin: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          color: backgroundColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      gravity: ToastGravity.TOP,
      toastDuration: Duration(seconds: seconds ?? 3),
    );
  }
}
