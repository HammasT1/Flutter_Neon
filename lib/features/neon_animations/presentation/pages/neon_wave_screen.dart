import 'package:flutter/material.dart';
import 'dart:math' as math;

import '../../../../core/theme/neon_styles.dart';
import '../../../../core/widgets/neon_scaffold.dart';
import '../demo_catalog.dart';

class NeonWaveScreen extends StatefulWidget {
  const NeonWaveScreen({super.key});

  @override
  State<NeonWaveScreen> createState() => _NeonWaveScreenState();
}

class _NeonWaveScreenState extends State<NeonWaveScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  static const _waveColors = [
    NeonColors.cyan,
    NeonColors.pink,
    NeonColors.lime,
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NeonScaffold(
      title: demoFor('/waves').title,
      heroTag: '/waves',
      accent: demoFor('/waves').color,
      // The waves share one controller, so a single builder repaints all three
      // and they size themselves to the screen instead of a fixed 300x200.
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: RepaintBoundary(
          child: AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return Column(
                children: [
                  for (final color in _waveColors)
                    Expanded(
                      child: CustomPaint(
                        painter: WavePainter(
                          progress: _animationController.value,
                          color: color,
                        ),
                        size: Size.infinite,
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class WavePainter extends CustomPainter {
  final double progress;
  final Color color;

  WavePainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);

    final path = Path();
    final waveHeight = 30.0;
    final wavelength = 80.0;

    path.moveTo(0, size.height / 2);

    for (double x = 0; x <= size.width; x += 5) {
      final y =
          size.height / 2 +
          waveHeight *
              math.sin((x / wavelength + progress * 2 * math.pi) * math.pi);
      path.lineTo(x, y);
    }

    canvas.drawPath(path, paint);

    // Draw glow effect
    final glowPaint = Paint()
      ..color = color.withValues(alpha: 0.3)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    canvas.drawPath(path, glowPaint);

    // Draw circles at wave peaks
    for (double i = 0; i < 4; i++) {
      final x = (i + progress) % 4 * (size.width / 3.5);
      final y =
          size.height / 2 +
          waveHeight *
              math.sin((x / wavelength + progress * 2 * math.pi) * math.pi);

      canvas.drawCircle(
        Offset(x, y),
        5,
        Paint()
          ..color = color
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
      );

      canvas.drawCircle(
        Offset(x, y),
        12,
        Paint()
          ..color = color.withValues(alpha: 0.2)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );
    }
  }

  @override
  bool shouldRepaint(WavePainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}
