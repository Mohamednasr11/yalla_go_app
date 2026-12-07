import 'package:flutter/widgets.dart';
import 'package:yalla_go_app/core/responsive_layout/ResponsiveArch/responsive_builder.dart';

class AppSpacing {
  AppSpacing._();

  static const xs = Scale(mobile: 4, largeMobile: 6);
  static const sm = Scale(mobile: 8, largeMobile: 12);
  static const md = Scale(mobile: 16, largeMobile: 20);
  static const lg = Scale(mobile: 24, largeMobile: 32);
  static const xl = Scale(mobile: 32, largeMobile: 48);
}

class Scale {
  const Scale({
    required this.mobile,
    required this.largeMobile,
  });

  final double mobile;
  final double largeMobile;
}

class ResponsiveSpacing extends StatelessWidget {
  const ResponsiveSpacing(this.scale, {super.key, this.axis = Axis.vertical});

  final Scale? scale;
  final Axis axis;

  static Widget gap(
    BuildContext context, {
    double base = 16,
    bool vertical = true,
  }) {
    final value = context.responsive.value(
      mobile: base,
      largeMobile: base * 1.5,
    );
    return vertical ? SizedBox(height: value) : SizedBox(width: value);
  }

  @override
  Widget build(BuildContext context) {
    if (scale == null) return const SizedBox.shrink();
    final value = context.responsive.value(
      mobile: scale!.mobile,
      largeMobile: scale!.largeMobile,
    );
    return axis == Axis.vertical
        ? SizedBox(height: value)
        : SizedBox(width: value);
  }
}
