import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/yalla_go/features/customer/MainScreen/presentation/widgets/line_painter.dart';

class NavItem extends StatelessWidget {
  const NavItem({
    required this.assetPath,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.isLoading = false,
    this.showBadge = false,
    this.iconHeight,
    this.iconWidth,
    super.key,
  });

  final String assetPath;
  final String label;
  final bool isSelected;
  final bool isLoading;
  final double? iconWidth;
  final double? iconHeight;
  final bool showBadge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final selectedColor = context.color.primaryLight;
    final unselectedColor = context.color.textColor.withValues(alpha: 0.5);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 6.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 1. Icon with optional Badge
                Stack(
                  children: [
                    SvgPicture.asset(
                      assetPath,
                      height: iconHeight ?? 18.h,
                      width: iconWidth ?? 18.w,
                      colorFilter: ColorFilter.mode(
                        isSelected ? selectedColor : unselectedColor,
                        BlendMode.srcIn,
                      ),
                    ),
                    if (showBadge)
                      Positioned(
                        top: 0.h,
                        left: 0.w,
                        child: Container(
                          width: 8.w,
                          height: 8.w,
                          decoration: BoxDecoration(
                            color: Colors.redAccent,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: context.color.backGColor!,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 4.h),
                // 2. Label (Always Visible)
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    style: context.textStyleSmall.copyWith(
                      color: isSelected ? selectedColor : unselectedColor,
                      fontWeight: isSelected
                          ? FontWeightHelper.bold
                          : FontWeightHelper.medium,
                      fontSize: 11.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 3. Indicator Line (Below the content)
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: isSelected ? 0.8 : 0.0),
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            builder: (context, value, child) {
              return CustomPaint(
                size: Size(45.w, 1), // Bolder indicator line
                painter: IndicatorPainter(
                  progress: value,
                  color: selectedColor,
                ),
              );
            },
          ),
          SizedBox(height: 4.h),
        ],
      ),
    );
  }
}
