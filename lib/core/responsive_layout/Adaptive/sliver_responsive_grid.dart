import 'package:flutter/material.dart';
import 'package:yalla_go_app/core/responsive_layout/ResponsiveArch/responsive_builder.dart';

class SliverResponsiveGrid extends StatelessWidget {
  const SliverResponsiveGrid({
    required this.itemCount,
    required this.itemBuilder,
    this.mobileColumns = 2,
    this.largeMobileColumns = 3,
    this.spacing = 12,
    this.childAspectRatio = 0.75,
    super.key,
  });

  final int itemCount;
  final Widget Function(BuildContext, int) itemBuilder;
  final int mobileColumns;
  final int largeMobileColumns;
  final double spacing;
  final double childAspectRatio;

  @override
  Widget build(BuildContext context) {
    final columns = context.responsive.value(
      mobile: mobileColumns,
      largeMobile: largeMobileColumns,
    );

    return SliverGrid(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: spacing,
        crossAxisSpacing: spacing,
        childAspectRatio: childAspectRatio,
      ),
      delegate: SliverChildBuilderDelegate(
        itemBuilder,
        childCount: itemCount,
      ),
    );
  }
}
