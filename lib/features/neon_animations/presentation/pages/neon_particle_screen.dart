import 'package:flutter/material.dart';
import 'dart:math' as math;

import '../../../../core/theme/neon_styles.dart';
import '../../../../core/widgets/glass_panel.dart';
import '../../../../core/widgets/neon_scaffold.dart';
import '../demo_catalog.dart';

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
            NeonColors.cyan,
            NeonColors.pink,
            NeonColors.lime,
            NeonColors.purple,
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
    final accent = demoFor('/particles').color;
    return NeonScaffold(
      title: demoFor('/particles').title,
      heroTag: '/particles',
      accent: accent,
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: ParticlePainter(_particles)),
          ),
          Center(
            child: GlassPanel(
              accent: accent,
              glow: 0.6,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'NEON PARTICLES',
                    style: NeonStyles.display(
                      size: 22,
                      color: accent,
                    ).copyWith(shadows: NeonStyles.textGlow(accent)),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Floating particles animated',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: NeonColors.textMuted,
                      letterSpacing: 1,
                    ),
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
          ..color = particle.color.withValues(alpha: 0.1)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
      );
    }
  }

  @override
  bool shouldRepaint(ParticlePainter oldDelegate) => true;
}
