import 'package:flutter/material.dart';
import 'package:path_drawing/path_drawing.dart';

import '../view/streakScreen.dart';

class PathPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();

    path.moveTo(
      streakPositions.first.dx * size.width,
      streakPositions.first.dy * size.height,
    );

    for (int i = 1; i < streakPositions.length; i++) {
      final prev = streakPositions[i - 1];
      final curr = streakPositions[i];

      final control = Offset(
        ((prev.dx + curr.dx) / 2) * size.width,
        ((prev.dy + curr.dy) / 2) * size.height - 40,
      );

      path.quadraticBezierTo(
        control.dx,
        control.dy,
        curr.dx * size.width,
        curr.dy * size.height,
      );
    }

    final dashedPath = dashPath(
      path,
      dashArray: CircularIntervalList<double>([10, 10]),
    );

    canvas.drawPath(dashedPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
