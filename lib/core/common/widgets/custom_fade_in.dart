import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

abstract class CustomFadeInWidget extends StatelessWidget {
  const CustomFadeInWidget({
    required this.duration,
    required this.child,
    super.key,
  });

  final Widget child;
  final int duration;

  @override
  Widget build(BuildContext context) {
    // مررنا الـ context هنا للدالة
    return buildAnimation(
      context,
      delay: const Duration(milliseconds: 300),
      duration: Duration(milliseconds: duration),
      child: child,
    );
  }

  @protected
  Widget buildAnimation(
    BuildContext context, {
    required Duration delay,
    required Duration duration,
    required Widget child,
  });
}

class CustomFadeInDown extends CustomFadeInWidget {
  const CustomFadeInDown({
    required super.duration,
    required super.child,
    super.key,
  });

  @override
  Widget buildAnimation(
    BuildContext context, {
    required Duration delay,
    required Duration duration,
    required Widget child,
  }) {
    return FadeInDown(delay: delay, duration: duration, child: child);
  }
}

class CustomFadeInUp extends CustomFadeInWidget {
  const CustomFadeInUp({
    required super.duration,
    required super.child,
    super.key,
  });

  @override
  Widget buildAnimation(
    BuildContext context, {
    required Duration delay,
    required Duration duration,
    required Widget child,
  }) {
    return FadeInUp(delay: delay, duration: duration, child: child);
  }
}

class CustomFadeInLeft extends CustomFadeInWidget {
  const CustomFadeInLeft({
    required super.duration,
    required super.child,
    super.key,
  });

  @override
  Widget buildAnimation(
    BuildContext context, {
    required Duration delay,
    required Duration duration,
    required Widget child,
  }) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return isRtl
        ? FadeInRight(delay: delay, duration: duration, child: child)
        : FadeInLeft(delay: delay, duration: duration, child: child);
  }
}

class CustomFadeInRight extends CustomFadeInWidget {
  const CustomFadeInRight({
    required super.duration,
    required super.child,
    super.key,
  });

  @override
  Widget buildAnimation(
    BuildContext context, {
    required Duration delay,
    required Duration duration,
    required Widget child,
  }) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return isRtl
        ? FadeInLeft(delay: delay, duration: duration, child: child)
        : FadeInRight(delay: delay, duration: duration, child: child);
  }
}
