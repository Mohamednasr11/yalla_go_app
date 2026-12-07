import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yalla_go_app/core/common/widgets/custom_fade_in.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/yalla_go/features/admin/drawer/widgets/drawer_item_model.dart';

class DrawerMenuItem extends StatelessWidget {
  const DrawerMenuItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final DrawerItemModel item;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return CustomFadeInRight(
      duration: 300,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        hoverColor: context.color.primaryLight.withValues(alpha: 0.1),
        splashColor: context.color.primaryLight.withValues(alpha: 0.2),
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? context.color.primaryLight : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
            child: Row(
              children: [
                _buildIcon(context),
                SizedBox(width: 16.w),
                Expanded(
                  child: Text(
                    context.tr(item.labelKey),
                    style: context.textStyleMedium.copyWith(
                      color: isSelected
                          ? Colors.white
                          : context.color.textColor,
                      fontSize: 15.sp,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.w500,
                    ),
                  ),
                ),
                if (isSelected) SizedBox(width: 8.w),
                if (isSelected)
                  Icon(
                    Directionality.of(context) == TextDirection.rtl
                        ? Icons.arrow_back_ios_new
                        : Icons.arrow_forward_ios,
                    size: 14.sp,
                    color: Colors.white,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(BuildContext context) {
    final color = isSelected
        ? Colors.white
        : context.color.textColor.withValues(alpha: 0.6);

    if (item.iconPath.endsWith('.svg')) {
      return SvgPicture.asset(
        item.iconPath,
        width: 24.sp,
        height: 24.sp,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      );
    } else {
      return Image.asset(
        item.iconPath,
        width: 24.sp,
        height: 24.sp,
        color: color,
      );
    }
  }
}
