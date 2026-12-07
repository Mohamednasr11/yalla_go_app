import 'package:flutter/material.dart';
import 'package:yalla_go_app/core/responsive_layout/ResponsiveArch/responsive_device.dart';

typedef ResponsiveBuilder = Widget Function(BuildContext context);

class ResponsiveLayout extends StatelessWidget {

  const ResponsiveLayout({
    super.key,
    this.mobile,
    this.largeMobile,
    this.mobileBuilder,
    this.largeMobileBuilder,
  });
  final Widget? mobile;
  final Widget? largeMobile;

  final ResponsiveBuilder? mobileBuilder;
  final ResponsiveBuilder? largeMobileBuilder;

  @override
  Widget build(BuildContext context) {
    final type = ResponsiveDevice.type(context);

    if (type == DeviceType.largePhone) {
      if (largeMobileBuilder != null) return largeMobileBuilder!(context);
      if (largeMobile != null) return largeMobile!;
    }

    if (mobileBuilder != null) return mobileBuilder!(context);
    return mobile ?? const SizedBox.shrink();
  }
}
