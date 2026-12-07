import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/app_cubit/app_cubit.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/yalla_go/features/customer/profile/presentation/widgets/setting_item_widget.dart';

class ThemeWidget extends StatelessWidget {
  const ThemeWidget({required this.cubit, super.key});

  final AppCubit cubit;

  @override
  Widget build(BuildContext context) {
    return SettingItemWidget(
      icon: cubit.state.themeMode == ThemeMode.dark
          ? Icons.light_mode_rounded
          : Icons.dark_mode_rounded,
      title: context.tr(AppKeys.appearance),
      trailing: Icon(
        Icons.circle,
        color: cubit.state.themeMode == ThemeMode.dark
            ? Colors.amber
            : Colors.blueGrey,
        size: 12.sp,
      ),
      onTap: cubit.toggleTheme,
    );
  }
}
