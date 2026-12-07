import 'package:flutter/material.dart';

class CustomPainterWidget extends CustomPainter {
  CustomPainterWidget({
    required this.color,
  });

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paintFill0 = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path_0 = Path()
      ..moveTo(0, size.height * 0.3)
      ..lineTo(size.width, size.height * 0.8)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path_0, paintFill0);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
