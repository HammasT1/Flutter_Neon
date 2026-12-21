import 'package:flutter/material.dart';
import 'dart:math' as math;

import '../../../../core/theme/neon_styles.dart';
import '../../../../core/widgets/glass_panel.dart';
import '../../../../core/widgets/neon_scaffold.dart';
import '../demo_catalog.dart';

class LiquidEnergyScreen extends StatefulWidget {
  const LiquidEnergyScreen({super.key});
  @override
  State<LiquidEnergyScreen> createState() => _LiquidEnergyScreenState();
}

class _LiquidEnergyScreenState extends State<LiquidEnergyScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    final accent = demoFor('/energy').color;
    return NeonScaffold(
      title: demoFor('/energy').title,
      heroTag: '/energy',
      accent: accent,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RepaintBoundary(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return CustomPaint(
                    painter: EnergyPainter(_controller.value),
                    size: const Size(250, 250),
                  );
                },
              ),
            ),
            const SizedBox(height: 56),
            NeonCaption(
              'Three arcs orbiting at different radii',
              accent: accent,
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class EnergyPainter extends CustomPainter {
  final double progress;
  EnergyPainter(this.progress);

  static const _colors = [NeonColors.blue, NeonColors.purple, NeonColors.cyan];

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;

    for (int i = 0; i < 3; i++) {
      final paint = Paint()
        ..color = _colors[i].withValues(alpha: 0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 15);

      double rotation = progress * 2 * math.pi + (i * math.pi / 2);
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius - (i * 15)),
        rotation,
        math.pi / 2,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(EnergyPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
