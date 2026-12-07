import 'package:flutter/material.dart';

class IndicatorPainter extends CustomPainter {
  IndicatorPainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;

    final paint = Paint()
      ..color = color
      ..strokeWidth = 5 // Bolder stroke width
      ..strokeCap = StrokeCap.round;

    final startX = (size.width / 2) * (1 - progress);
    final endX = size.width - startX;

    // تغيير الـ y من 0 لـ size.height لنقل الخط للأسفل
    canvas.drawLine(
      Offset(startX, size.height), 
      Offset(endX, size.height), 
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant IndicatorPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
