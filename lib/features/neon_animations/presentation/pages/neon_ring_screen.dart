import 'package:flutter/material.dart';
import 'dart:math' as math;

class NeonRingScreen extends StatefulWidget {
  const NeonRingScreen({super.key});

  @override
  State<NeonRingScreen> createState() => _NeonRingScreenState();
}

class _NeonRingScreenState extends State<NeonRingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 4),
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
    return Scaffold(
      appBar: AppBar(title: const Text('NEON RINGS'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return CustomPaint(
                  painter: RingPainter(progress: _animationController.value),
                  size: const Size(300, 300),
                );
              },
            ),
            const SizedBox(height: 50),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.pinkAccent, width: 1.5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'Expanding neon rings with pulse effect',
                style: TextStyle(color: Colors.pinkAccent, letterSpacing: 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RingPainter extends CustomPainter {
  final double progress;

  RingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final baseRadius = 50.0;

    // Draw multiple rings with phase offset
    for (int i = 0; i < 4; i++) {
      final phaseOffset = (i / 4) * 2 * math.pi;
      final animatedProgress = (progress + phaseOffset / (2 * math.pi)) % 1;

      // Ring 1: Expanding cyan
      final radius1 = baseRadius + animatedProgress * 80;
      final opacity1 = (1 - animatedProgress).clamp(0.0, 1.0);

      canvas.drawCircle(
        center,
        radius1,
        Paint()
          ..color = Colors.cyanAccent.withOpacity(opacity1 * 0.8)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
      );

      // Ring 2: Expanding magenta
      final radius2 = baseRadius + animatedProgress * 100;
      final opacity2 = (1 - animatedProgress * 1.2).clamp(0.0, 1.0);

      canvas.drawCircle(
        center,
        radius2,
        Paint()
          ..color = Colors.pinkAccent.withOpacity(opacity2 * 0.6)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
      );
    }

    // Central pulsing circle
    final pulseRadius = 20 + 10 * math.sin(progress * 2 * math.pi);
    canvas.drawCircle(
      center,
      pulseRadius,
      Paint()
        ..color = Colors.cyanAccent
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );

    // Inner glow
    canvas.drawCircle(
      center,
      pulseRadius * 1.5,
      Paint()
        ..color = Colors.cyanAccent.withOpacity(0.2)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
  }

  @override
  bool shouldRepaint(RingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
