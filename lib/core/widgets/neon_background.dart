import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/neon_styles.dart';

/// Slow animated backdrop shared by every screen: drifting glow orbs over a
/// faint scrolling grid. [accent] tints the largest orb.
class NeonBackground extends StatefulWidget {
  const NeonBackground({super.key, this.accent = NeonColors.cyan});

  final Color accent;

  @override
  State<NeonBackground> createState() => _NeonBackgroundState();
}

class _NeonBackgroundState extends State<NeonBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 24),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        painter: _BackgroundPainter(_controller, widget.accent),
        size: Size.infinite,
        isComplex: true,
        willChange: true,
      ),
    );
  }
}

class _BackgroundPainter extends CustomPainter {
  _BackgroundPainter(this.animation, this.accent) : super(repaint: animation);

  final Animation<double> animation;
  final Color accent;

  static const double _gridSpacing = 36;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final t = animation.value * 2 * math.pi;

    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF080A15), NeonColors.background, Color(0xFF0B0616)],
        ).createShader(rect),
    );

    // Orbs move on closed curves (integer frequencies), so the loop is seamless.
    final shortest = size.shortestSide;
    _orb(
      canvas,
      Offset(
        size.width * (0.25 + 0.12 * math.sin(t)),
        size.height * (0.2 + 0.06 * math.cos(2 * t)),
      ),
      shortest * 0.7,
      accent,
      0.22,
    );
    _orb(
      canvas,
      Offset(
        size.width * (0.8 + 0.1 * math.cos(t + 1)),
        size.height * (0.55 + 0.08 * math.sin(t + 1)),
      ),
      shortest * 0.6,
      NeonColors.purple,
      0.16,
    );
    _orb(
      canvas,
      Offset(
        size.width * (0.35 + 0.12 * math.sin(2 * t + 2)),
        size.height * (0.92 + 0.04 * math.cos(t + 2)),
      ),
      shortest * 0.55,
      NeonColors.pink,
      0.12,
    );

    // Faint grid drifting downwards.
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.035)
      ..strokeWidth = 0.6;
    final shift = (animation.value * _gridSpacing * 6) % _gridSpacing;
    for (double x = 0; x <= size.width; x += _gridSpacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = shift - _gridSpacing; y <= size.height; y += _gridSpacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Vignette to keep focus on the content.
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          radius: 1.1,
          colors: [Colors.transparent, Colors.black.withValues(alpha: 0.55)],
        ).createShader(rect),
    );
  }

  void _orb(
    Canvas canvas,
    Offset center,
    double radius,
    Color color,
    double alpha,
  ) {
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = RadialGradient(
          colors: [
            color.withValues(alpha: alpha),
            color.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: center, radius: radius)),
    );
  }

  @override
  bool shouldRepaint(_BackgroundPainter oldDelegate) =>
      oldDelegate.accent != accent || oldDelegate.animation != animation;
}
