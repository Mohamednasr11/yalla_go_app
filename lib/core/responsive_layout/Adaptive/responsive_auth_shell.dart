import 'package:flutter/material.dart';

class ResponsiveAuthShell extends StatelessWidget {
  const ResponsiveAuthShell({
    required this.child,
    this.brandingImage,
    this.backgroundColor,
    super.key,
  });

  final Widget child;
  final String? brandingImage;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: child,
          ),
        ),
      ),
    );
  }
}
