import 'package:flutter/material.dart';
import 'package:responsive_zoom/responsive_zoom.dart' as pkg;


class ResponsiveZoomScope extends StatelessWidget {
  const ResponsiveZoomScope({
    required this.child,
    required this.referenceSize,
    super.key,
  });
  
  final Widget child;
  final Size referenceSize;

  @override
  Widget build(BuildContext context) {
    // Lock zoom logic to mobile behavior for a consistent phone experience
    pkg.ResponsiveZoom.setReferenceSize(referenceSize: referenceSize);
    return pkg.ResponsiveZoom(child: child);
  }
}
