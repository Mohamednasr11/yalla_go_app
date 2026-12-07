import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/extensions/localization_extension.dart';
import 'package:yalla_go_app/core/language_settings/app_language_keys.dart';

class CategoryNameTextField extends StatefulWidget {
  const CategoryNameTextField({
    required this.controller,
    this.textInputAction,
    this.onFieldSubmitted,
    this.focusNode,
    this.hintText,
    this.keyboardType,
    this.validator,
    this.contentPadding,
    this.maxLines = 1,
    this.minLines,
    super.key,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final EdgeInsets? contentPadding;
  final TextInputAction? textInputAction;
  final Function(String)? onFieldSubmitted;
  final String? hintText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final int? maxLines;
  final int? minLines;

  @override
  State<CategoryNameTextField> createState() => _CategoryNameTextFieldState();
}

class _CategoryNameTextFieldState extends State<CategoryNameTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      textInputAction: widget.textInputAction,
      keyboardType: widget.keyboardType,
      onFieldSubmitted: widget.onFieldSubmitted,
      maxLines: widget.maxLines,
      minLines: widget.minLines,
      decoration: InputDecoration(
        contentPadding:
            widget.contentPadding ??
            EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        filled: true,
        fillColor: context.color.mainColor,
        hintText: widget.hintText ?? context.tr(AppKeys.categoryName),
        hintStyle: context.textStyleMedium.copyWith(
          color: context.color.textColor.withValues(alpha: 0.5),
          fontSize: 14.sp,
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: context.color.borderColor ?? Colors.grey,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(12.r),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: context.color.borderColor ?? Colors.grey,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(12.r),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: context.color.primaryLight, width: 1.5),
          borderRadius: BorderRadius.circular(12.r),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
          borderRadius: BorderRadius.circular(12.r),
        ),
        errorStyle: context.textStyleMedium.copyWith(
          fontSize: 14.sp,
          color: Colors.red,
        ),
      ),
      style: context.textStyleMedium.copyWith(
        color: context.color.textColor,
        fontSize: 16.sp,
      ),
      validator:
          widget.validator ??
          (value) {
            if (value == null || value.trim().isEmpty) {
              return context.tr(AppKeys.categoryIsNameRequired);
            }

            if (value.trim().length < 3) {
              return context.tr(AppKeys.minimum3);
            }

            return null;
          },
    );
  }
}
