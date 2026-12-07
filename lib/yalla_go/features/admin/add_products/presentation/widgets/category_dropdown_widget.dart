import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/common/widgets/custom_fade_in.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';
import 'package:yalla_go_app/core/utils/loading_shimmer.dart';
import 'package:yalla_go_app/yalla_go/features/admin/add_categories/'
    'presentation/bloc/GetAllCategories/get_all_categories_admin_bloc.dart';

class CategoryDropdownWidget extends StatelessWidget {
  const CategoryDropdownWidget({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetAllCategoriesAdminBloc, GetAllCategoriesAdminState>(
      builder: (context, state) {
        return state.maybeWhen(
          success: (categories) {
            return CustomFadeInRight(
              duration: 500,
              child: DropdownButtonFormField<String>(
                isExpanded: true,
                dropdownColor: context.color.mainColor,
                borderRadius: BorderRadius.circular(12.r),
                hint: Text(
                  context.tr(AppKeys.selectCategory),
                  style: context.textStyleMedium.copyWith(
                    fontWeight: FontWeightHelper.w500,
                    color: context.color.textColor.withValues(alpha: 0.7),
                    fontSize: 14.sp,
                  ),
                ),
                decoration: InputDecoration(
                  hintFadeDuration: const Duration(seconds: 1),
                  filled: true,
                  fillColor: context.color.mainColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide(
                      color: context.color.borderColor ?? Colors.grey,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide(
                      color: context.color.borderColor ?? Colors.grey,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    borderSide: BorderSide(
                      color: context.color.primaryLight,
                      width: 1.5,
                    ),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 12.h,
                  ),
                ),
                initialValue: controller.text.isEmpty ? null : controller.text,
                iconEnabledColor: context.color.primaryLight,
                selectedItemBuilder: (context) {
                  return categories.where((cat) => cat.id != null).map((cat) {
                    return Text(
                      cat.name ?? '',
                      style: context.textStyleMedium.copyWith(
                        color: context.color.textColor,
                        fontWeight: FontWeightHelper.w500,
                        fontSize: 14.sp,
                      ),
                    );
                  }).toList();
                },
                items: categories.where((cat) => cat.id != null).map((cat) {
                  return DropdownMenuItem<String>(
                    value: cat.id,
                    child: Text(
                      cat.name ?? '',
                      style: context.textStyleMedium.copyWith(
                        color: context.color.textColor,
                        fontWeight: FontWeightHelper.w500,
                        fontSize: 13.sp,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  controller.text = value ?? '';
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select a category';
                  }
                  return null;
                },
              ),
            );
          },
          loading: () => LoadingShimmer(height: 50.h, width: double.infinity),
          orElse: () => const Text('Error loading categories'),
        );
      },
    );
  }
}
