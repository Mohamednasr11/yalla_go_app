import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:yalla_go_app/core/extensions/context_extensions.dart';
import 'package:yalla_go_app/core/fontHelper/font_weight.dart';

class SectionLabel extends StatelessWidget {
  const SectionLabel({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: context.textStyleMedium.copyWith(
        fontWeight: FontWeightHelper.bold,
        color: context.color.textColor,
        fontSize: 16.sp,
      ),
    );
  }
}
