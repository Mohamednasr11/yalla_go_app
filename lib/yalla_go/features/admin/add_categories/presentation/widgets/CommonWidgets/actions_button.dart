import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';

class ModernActionButtonWidget extends StatelessWidget {
  const ModernActionButtonWidget({
    required this.onPressed,
    this.label,
    super.key,
    this.color,
    this.icon,
  });

  final String? label;
  final VoidCallback onPressed;
  final Color? color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: onPressed,
        child: Container(
          height: 40.h,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: color?.withValues(alpha: 0.15) ??
                context.color.primaryLight.withValues(alpha: 0.1),
            border: Border.all(
              color: color?.withValues(alpha: 0.5) ??
                  context.color.primaryLight.withValues(alpha: 0.3),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null)
                Icon(
                  icon,
                  color: color ?? context.color.textColor,
                  size: 18.sp,
                ),
              if (icon != null && label != null) SizedBox(width: 8.w),
              if (label != null)
                Text(
                  label!,
                  style: context.textStyleMedium.copyWith(
                    color: context.color.textColor,
                    fontSize: 13.sp,
                    fontWeight: FontWeightHelper.bold,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
