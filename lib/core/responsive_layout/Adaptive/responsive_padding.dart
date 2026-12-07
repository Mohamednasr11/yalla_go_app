import 'package:flutter/material.dart';
import 'package:yalla_go_app/core/responsive_layout/ResponsiveArch/responsive_builder.dart';

class AdaptiveSpacing extends StatelessWidget {
  const AdaptiveSpacing({
    required this.child,
    required this.mobile,
    this.largeMobile,
    this.axis,
    super.key,
  });

  final Widget child;
  final double mobile;
  final double? largeMobile;
  final Axis? axis;

  @override
  Widget build(BuildContext context) {
    final value = context.responsive.value(
      mobile: mobile,
      largeMobile: largeMobile,
    );
    final padding = switch (axis) {
      Axis.vertical => EdgeInsets.symmetric(vertical: value),
      Axis.horizontal => EdgeInsets.symmetric(horizontal: value),
      null => EdgeInsets.all(value),
    };
    return Padding(padding: padding, child: child);
  }
}
