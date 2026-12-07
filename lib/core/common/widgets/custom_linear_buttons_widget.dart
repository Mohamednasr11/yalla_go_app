import 'package:flutter/material.dart';

class CustomLinearButtonsWidget extends StatelessWidget {
  const CustomLinearButtonsWidget({
     required this.height, required this.width, this.onPressed,
    this.radius,
    this.child,
    super.key,
  });

  final VoidCallback? onPressed;
  final Widget? child;
  final double height;
  final double width;
  final BorderRadius? radius;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: radius ?? BorderRadius.circular(16),
        child: Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            borderRadius: radius ?? BorderRadius.circular(16),
            color: theme.colorScheme.primary,
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.primary.withValues(alpha: 0.2),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: child,
          ),
        ),
      ),
    );
  }
}
