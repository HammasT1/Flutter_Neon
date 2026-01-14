import 'dart:math';
import 'package:flutter/material.dart';

class NeonBackgroundScreen extends StatefulWidget {
  const NeonBackgroundScreen({super.key});

  @override
  State<NeonBackgroundScreen> createState() => _NeonBackgroundScreenState();
}

class _NeonBackgroundScreenState extends State<NeonBackgroundScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Offset> _particles = List.generate(
    50,
    (i) => Offset(Random().nextDouble(), Random().nextDouble()),
  );

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Neon Particles"),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: _ParticlePainter(_particles, _controller.value),
            child: const Center(
              child: Text(
                "DRIVING INTO THE VOID",
                style: TextStyle(
                  color: Colors.white24,
                  fontSize: 24,
                  letterSpacing: 4,
                ),
              ),
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _ParticlePainter extends CustomPainter {
  final List<Offset> particles;
  final double progress;
  _ParticlePainter(this.particles, this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.purpleAccent
      ..strokeWidth = 2;
    for (var p in particles) {
      double y = (p.dy + progress) % 1.0 * size.height;
      double x = p.dx * size.width;
      canvas.drawCircle(
        Offset(x, y),
        2,
        paint..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
      );
      canvas.drawCircle(Offset(x, y), 1, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
