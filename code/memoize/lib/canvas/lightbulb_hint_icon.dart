import 'package:flutter/material.dart';

class LightbulbPainter extends CustomPainter {
  final Color color;
  const LightbulbPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final outline = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final fill = Paint()
      ..color = const Color(0xFFF4E06D)
      ..style = PaintingStyle.fill;

    // Bulb
    final bulb = Rect.fromLTWH(
      size.width * 0.2,
      size.height * 0.05,
      size.width * 0.6,
      size.height * 0.7,
    );

    canvas.drawOval(bulb, fill);
    canvas.drawOval(bulb, outline);

    // Filament
    canvas.drawLine(
      Offset(size.width * 0.4, size.height * 0.45),
      Offset(size.width * 0.4, size.height * 0.7),
      outline,
    );

    canvas.drawLine(
      Offset(size.width * 0.6, size.height * 0.45),
      Offset(size.width * 0.6, size.height * 0.7),
      outline,
    );

    canvas.drawArc(
      Rect.fromLTWH(
        size.width * 0.4,
        size.height * 0.4,
        size.width * 0.2,
        size.height * 0.15,
      ),
      0,
      3.14,
      false,
      outline,
    );

    // Base
    final base = Rect.fromLTWH(
      size.width * 0.35,
      size.height * 0.75,
      size.width * 0.3,
      size.height * 0.18,
    );

    canvas.drawRect(base, Paint()..color = Colors.grey.shade300);
    canvas.drawRect(base, outline);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
