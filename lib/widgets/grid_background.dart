import 'package:flutter/material.dart';
import '../core/theme/color_palette.dart';

/// Subtle architectural engineering grid background with restrained radial glow.
class EngineeringGridBackground extends StatelessWidget {
  const EngineeringGridBackground({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.portfolioColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        Positioned.fill(
          child: CustomPaint(
            painter: _GridPainter(
              lineColor: colors.gridLine.withOpacity(isDark ? 0.55 : 0.7),
              accentGlow: colors.accent.withOpacity(isDark ? 0.08 : 0.05),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _GridPainter extends CustomPainter {
  const _GridPainter({
    required this.lineColor,
    required this.accentGlow,
  });

  final Color lineColor;
  final Color accentGlow;

  @override
  void paint(Canvas canvas, Size size) {
    const step = 48.0;
    final paint = Paint()
      ..color = lineColor
      ..strokeWidth = 1;

    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    // Restrained top-right radial glow
    final glowCenter = Offset(size.width * 0.78, 220);
    final glowRect = Rect.fromCircle(center: glowCenter, radius: 440);
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: <Color>[
          accentGlow,
          accentGlow.withOpacity(0),
        ],
      ).createShader(glowRect);

    canvas.drawCircle(glowCenter, 440, glowPaint);
  }

  @override
  bool shouldRepaint(covariant _GridPainter oldDelegate) {
    return oldDelegate.lineColor != lineColor ||
        oldDelegate.accentGlow != accentGlow;
  }
}
