import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../utils/app_colors.dart';

/// Draws a subtle Konark Sun Temple chakra watermark inspired by the Odisha Paribar portal.
class KonarkChakraPainter extends CustomPainter {
  const KonarkChakraPainter({
    this.color = AppColors.primaryCrimson,
    this.opacity = 0.08,
    this.strokeWidth = 1.4,
  });

  final Color color;
  final double opacity;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;

    final paint = Paint()
      ..color = color.withValues(alpha: opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final fillPaint = Paint()
      ..color = color.withValues(alpha: opacity * 0.85)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius * 0.96, paint);
    canvas.drawCircle(center, radius * 0.82, paint);
    canvas.drawCircle(center, radius * 0.30, paint);
    canvas.drawCircle(center, radius * 0.14, fillPaint);

    const spokeCount = 16;
    for (var i = 0; i < spokeCount; i++) {
      final angle = (2 * math.pi / spokeCount) * i;
      final inner = Offset(
        center.dx + radius * 0.30 * math.cos(angle),
        center.dy + radius * 0.30 * math.sin(angle),
      );
      final outer = Offset(
        center.dx + radius * 0.82 * math.cos(angle),
        center.dy + radius * 0.82 * math.sin(angle),
      );
      canvas.drawLine(inner, outer, paint);

      if (i.isEven) {
        final medallionCenter = Offset(
          center.dx + radius * 0.89 * math.cos(angle),
          center.dy + radius * 0.89 * math.sin(angle),
        );
        canvas.drawCircle(medallionCenter, radius * 0.035, fillPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant KonarkChakraPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.opacity != opacity ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}

/// Sambalpuri / Pattachitra geometric diamond-cross border strip from the reference UI.
class OdishaBorderStrip extends StatelessWidget {
  const OdishaBorderStrip({
    super.key,
    this.height = 10,
  });

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(
        painter: _SambalpuriBorderPainter(),
      ),
    );
  }
}

class _SambalpuriBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()..color = const Color(0xFFFDF3E7);
    canvas.drawRect(Offset.zero & size, bgPaint);

    final linePaint = Paint()
      ..color = AppColors.primaryCrimson
      ..strokeWidth = 1.1;

    canvas.drawLine(
      const Offset(0, 0.5),
      Offset(size.width, 0.5),
      linePaint,
    );
    canvas.drawLine(
      Offset(0, size.height - 0.5),
      Offset(size.width, size.height - 0.5),
      linePaint,
    );

    final diamondPaint = Paint()
      ..color = AppColors.primaryCrimson
      ..style = PaintingStyle.fill;
    final dotPaint = Paint()
      ..color = AppColors.saffronOrange
      ..style = PaintingStyle.fill;

    const step = 12.0;
    final cy = size.height / 2;
    for (var x = 6.0; x < size.width; x += step) {
      final path = Path()
        ..moveTo(x, cy - 3.2)
        ..lineTo(x + 3.4, cy)
        ..lineTo(x, cy + 3.2)
        ..lineTo(x - 3.4, cy)
        ..close();
      canvas.drawPath(path, diamondPaint);
      canvas.drawCircle(Offset(x + step / 2, cy), 1.3, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _SambalpuriBorderPainter oldDelegate) => false;
}

/// Golden Pattachitra corner scroll filigree painted in the 4 corners of cards.
class CornerFiligreePainter extends CustomPainter {
  const CornerFiligreePainter({
    this.color = AppColors.filigreeGold,
  });

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = color.withValues(alpha: 0.72)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25
      ..strokeCap = StrokeCap.round;

    final fill = Paint()
      ..color = color.withValues(alpha: 0.45)
      ..style = PaintingStyle.fill;

    void drawCorner(double dx, double dy, double sx, double sy) {
      canvas.save();
      canvas.translate(dx, dy);
      canvas.scale(sx, sy);

      final path = Path()
        ..moveTo(8, 22)
        ..quadraticBezierTo(8, 8, 22, 8)
        ..moveTo(10, 14)
        ..quadraticBezierTo(15, 11, 18, 17)
        ..moveTo(14, 10)
        ..quadraticBezierTo(11, 15, 17, 18);
      canvas.drawPath(path, stroke);
      canvas.drawCircle(const Offset(11, 11), 2.1, fill);
      canvas.restore();
    }

    drawCorner(0, 0, 1, 1);
    drawCorner(size.width, 0, -1, 1);
    drawCorner(0, size.height, 1, -1);
    drawCorner(size.width, size.height, -1, -1);
  }

  @override
  bool shouldRepaint(covariant CornerFiligreePainter oldDelegate) =>
      oldDelegate.color != color;
}
