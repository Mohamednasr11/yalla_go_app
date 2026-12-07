import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';

class CustomBottomSheet {
  const CustomBottomSheet._();

  static Future<void> showModalBottomSheetContainer({
    required BuildContext context,
    required Widget widget,
    Color? bgColor,
  }) async {
    await showModalBottomSheet<dynamic>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20.r),
        ),
      ),
      backgroundColor: bgColor ?? context.color.borderColor,
      isScrollControlled: true,
      barrierColor: Colors.transparent,
      builder: (context) {
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Padding(
              padding: EdgeInsets.all(16.sp),
              child: widget,
            ),
          ),
        );
      },
    ).whenComplete(() {});
  }

  /// New Method for Draggable Sheets to avoid 'hasSize' error
  static Future<void> showDraggableModalBottomSheetContainer({
    required BuildContext context,
    required Widget widget,
    Color? bgColor,
  }) async {
    await showModalBottomSheet<dynamic>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20.r),
        ),
      ),
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (context) {
        return widget;
      },
    ).whenComplete(() {});
  }
}
