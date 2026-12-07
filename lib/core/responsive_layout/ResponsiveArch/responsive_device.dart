import 'package:flutter/cupertino.dart';
import 'package:yalla_go_app/core/responsive_layout/ResponsiveArch/breakpoints.dart';

enum DeviceType { phone, largePhone }

class ResponsiveDevice {
  static DeviceType type(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= ResponsiveBreakpoints.largePhone) return DeviceType.largePhone;
    return DeviceType.phone;
  }

  static bool isPhone(BuildContext context) =>
      type(context) == DeviceType.phone;

  static bool isLargePhone(BuildContext context) =>
      type(context) == DeviceType.largePhone;
      
  /// For compatibility with existing mobile code
  static bool isMobile(BuildContext context) => true;
}
