import 'package:flutter/material.dart';
import 'dart:math' as math;

class NeonWaveScreen extends StatefulWidget {
  const NeonWaveScreen({super.key});

  @override
  State<NeonWaveScreen> createState() => _NeonWaveScreenState();
}

class _NeonWaveScreenState extends State<NeonWaveScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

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
    return Scaffold(
      appBar: AppBar(title: const Text('WAVE ANIMATION'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return CustomPaint(
                  painter: WavePainter(
                    progress: _animationController.value,
                    color: Colors.cyanAccent,
                  ),
                  size: const Size(300, 200),
                );
              },
            ),
            const SizedBox(height: 40),
            AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return CustomPaint(
                  painter: WavePainter(
                    progress: _animationController.value,
                    color: Colors.pinkAccent,
                  ),
                  size: const Size(300, 200),
                );
              },
            ),
            const SizedBox(height: 40),
            AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return CustomPaint(
                  painter: WavePainter(
                    progress: _animationController.value,
                    color: Colors.limeAccent,
                  ),
                  size: const Size(300, 200),
                );
              },
            ),
          ],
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
      ..color = color.withOpacity(0.3)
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
          ..color = color.withOpacity(0.2)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );
    }
  }

  @override
  bool shouldRepaint(WavePainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}
