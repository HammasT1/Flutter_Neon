import 'package:flutter/material.dart';
import 'dart:math' as math;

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
    return Scaffold(
      backgroundColor: const Color(0xFF020202),
      body: Center(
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

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;

    for (int i = 0; i < 3; i++) {
      final paint = Paint()
        ..color = [Colors.blue, Colors.purple, Colors.cyan][i].withOpacity(0.4)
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
  bool shouldRepaint(EnergyPainter oldDelegate) => true;
}
