import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';

class GlassButton extends StatelessWidget {
  const GlassButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    super.key,
    this.color,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        onTap: onPressed,
        child: Container(
          height: 38.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            color: (color ?? context.color.primaryDark).withValues(alpha: 0.15),
            border: Border.all(
              color: (color ?? context.color.primaryDark).withValues(
                alpha: 0.3,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: color ?? context.color.textColor),
              SizedBox(width: 6.w),
              Text(
                label,
                style: context.textStyleMedium.copyWith(
                  color: color ?? context.color.textColor,
                  fontSize: 12.sp,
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
