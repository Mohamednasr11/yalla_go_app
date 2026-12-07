import 'package:flutter/material.dart';
import 'package:yalla_go_app/core/responsive_layout/ResponsiveArch/responsive_builder.dart';

class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    this.itemCount,
    this.itemBuilder,
    this.children,
    this.mobileColumns = 2,
    this.largeMobileColumns = 2,
    this.spacing = 16,
    this.childAspectRatio = 0.75,
    this.padding,
    this.physics,
    this.shrinkWrap = false,
    super.key,
  }) : assert(
          children != null || (itemCount != null && itemBuilder != null),
          'You must provide either children or an itemBuilder with itemCount',
        );

  final int? itemCount;
  final Widget Function(BuildContext, int)? itemBuilder;
  final List<Widget>? children;
  final int mobileColumns;
  final int largeMobileColumns;
  final double spacing;
  final double childAspectRatio;
  final EdgeInsetsGeometry? padding;
  final ScrollPhysics? physics;
  final bool shrinkWrap;

  @override
  Widget build(BuildContext context) {
    final columns = context.isLargePhone ? largeMobileColumns : mobileColumns;

    if (children != null) {
      return GridView.count(
        padding: padding ?? const EdgeInsets.all(16),
        shrinkWrap: shrinkWrap,
        physics: physics ?? const BouncingScrollPhysics(),
        crossAxisCount: columns,
        crossAxisSpacing: spacing,
        mainAxisSpacing: spacing,
        childAspectRatio: childAspectRatio,
        children: children!,
      );
    }

    return GridView.builder(
      padding: padding ?? const EdgeInsets.all(16),
      shrinkWrap: shrinkWrap,
      physics: physics ?? const BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        childAspectRatio: childAspectRatio,
        crossAxisSpacing: spacing,
        mainAxisSpacing: spacing,
        crossAxisCount: columns,
      ),
      itemCount: itemCount,
      itemBuilder: itemBuilder!,
    );
  }
}
