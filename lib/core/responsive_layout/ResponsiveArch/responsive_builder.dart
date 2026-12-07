import 'package:flutter/material.dart';
import 'package:yalla_go_app/core/responsive_layout/ResponsiveArch/responsive_device.dart';

class ResponsiveInfo {
  ResponsiveInfo({required this.context});
  final BuildContext context;

  DeviceType get device => ResponsiveDevice.type(context);

  bool get isMobile => true;

  bool get isLargePhone => device == DeviceType.largePhone;

  double get width => MediaQuery.sizeOf(context).width;

  T value<T>({required T mobile, T? largeMobile}) {
    if (isLargePhone) return largeMobile ?? mobile;
    return mobile;
  }
}

extension ResponsiveContext on BuildContext {
  ResponsiveInfo get responsive => ResponsiveInfo(context: this);

  bool get isMobile => true;
  bool get isLargePhone => responsive.isLargePhone;

  EdgeInsets get responsivePadding {
    return responsive.value(
      mobile: const EdgeInsets.all(16),
      largeMobile: const EdgeInsets.all(20),
    );
  }
}
