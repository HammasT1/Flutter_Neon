import 'package:flutter/material.dart';
import 'dart:math' as math;

class NeonParticleScreen extends StatefulWidget {
  const NeonParticleScreen({super.key});

  @override
  State<NeonParticleScreen> createState() => _NeonParticleScreenState();
}

class _NeonParticleScreenState extends State<NeonParticleScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  final List<Particle> _particles = [];
  final math.Random _random = math.Random();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat();

    _generateParticles();
    _animationController.addListener(_updateParticles);
  }

  void _generateParticles() {
    _particles.clear();
    for (int i = 0; i < 50; i++) {
      _particles.add(
        Particle(
          x: _random.nextDouble() * 400,
          y: _random.nextDouble() * 800,
          vx: (_random.nextDouble() - 0.5) * 4,
          vy: (_random.nextDouble() - 0.5) * 4,
          size: _random.nextDouble() * 4 + 1,
          color: [
            Colors.cyanAccent,
            Colors.pinkAccent,
            Colors.limeAccent,
            Colors.purpleAccent,
          ][_random.nextInt(4)],
        ),
      );
    }
  }

  void _updateParticles() {
    for (var particle in _particles) {
      particle.x += particle.vx;
      particle.y += particle.vy;

      // Wrap around screen
      if (particle.x < 0) particle.x = 400;
      if (particle.x > 400) particle.x = 0;
      if (particle.y < 0) particle.y = 800;
      if (particle.y > 800) particle.y = 0;
    }
    setState(() {});
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PARTICLE FIELD'), centerTitle: true),
      body: Stack(
        children: [
          Container(
            color: Colors.black,
            child: CustomPaint(
              painter: ParticlePainter(_particles),
              size: Size.infinite,
            ),
          ),
          Center(
            child: Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.cyanAccent, width: 2),
                borderRadius: BorderRadius.circular(15),
                color: Colors.black.withOpacity(0.7),
              ),
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'NEON PARTICLES',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 3,
                      color: Colors.cyanAccent,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Floating particles animated',
                    style: TextStyle(color: Colors.white70, letterSpacing: 1),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Particle {
  double x, y, vx, vy, size;
  Color color;

  Particle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.size,
    required this.color,
  });
}

class ParticlePainter extends CustomPainter {
  final List<Particle> particles;

  ParticlePainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      canvas.drawCircle(
        Offset(particle.x, particle.y),
        particle.size,
        Paint()
          ..color = particle.color
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
      );

      // Draw glow effect
      canvas.drawCircle(
        Offset(particle.x, particle.y),
        particle.size * 2,
        Paint()
          ..color = particle.color.withOpacity(0.1)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
      );
    }
  }

  @override
  bool shouldRepaint(ParticlePainter oldDelegate) => true;
}
