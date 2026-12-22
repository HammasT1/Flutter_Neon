import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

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
  /// Seconds since the screen opened. The painter listens to this, so each
  /// frame repaints the particles without rebuilding any widgets.
  final ValueNotifier<double> _seconds = ValueNotifier(0);

  late final Ticker _ticker = createTicker(
    (elapsed) => _seconds.value =
        elapsed.inMicroseconds / Duration.microsecondsPerSecond,
  );

  // A fixed seed gives the same field every time, which lets screenshot tests
  // cover this screen.
  late final List<Particle> _particles = Particle.field(math.Random(42), 50);

  @override
  void initState() {
    super.initState();
    _ticker.start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _seconds.dispose();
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
            child: RepaintBoundary(
              child: CustomPaint(
                painter: ParticlePainter(_particles, _seconds),
              ),
            ),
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

/// One particle. Its position is worked out from the time, so nothing needs
/// updating between frames and the speed doesn't depend on the frame rate.
@immutable
class Particle {
  const Particle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.size,
    required this.color,
  });

  /// Starting position, as a fraction of the screen's width and height.
  final double x, y;

  /// Speed in logical pixels per second.
  final double vx, vy;

  final double size;
  final Color color;

  static const _colors = [
    NeonColors.cyan,
    NeonColors.pink,
    NeonColors.lime,
    NeonColors.purple,
  ];

  static List<Particle> field(math.Random random, int count) => List.generate(
    count,
    (_) => Particle(
      x: random.nextDouble(),
      y: random.nextDouble(),
      // Up to 2 pixels per frame at 60 fps in each direction, as before.
      vx: (random.nextDouble() - 0.5) * 240,
      vy: (random.nextDouble() - 0.5) * 240,
      size: random.nextDouble() * 4 + 1,
      color: _colors[random.nextInt(_colors.length)],
    ),
  );

  /// Where the particle is after [seconds], wrapping around the edges of an
  /// area of [size].
  Offset positionAt(double seconds, Size size) => Offset(
    (x * size.width + vx * seconds) % size.width,
    (y * size.height + vy * seconds) % size.height,
  );
}

class ParticlePainter extends CustomPainter {
  ParticlePainter(this.particles, this.seconds) : super(repaint: seconds);

  final List<Particle> particles;
  final ValueListenable<double> seconds;

  // Reused for every particle and frame instead of two new Paints each time.
  final Paint _core = Paint()
    ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);
  final Paint _glow = Paint()
    ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final t = seconds.value;

    for (final particle in particles) {
      final center = particle.positionAt(t, size);

      _core.color = particle.color;
      canvas.drawCircle(center, particle.size, _core);

      _glow.color = particle.color.withValues(alpha: 0.1);
      canvas.drawCircle(center, particle.size * 2, _glow);
    }
  }

  @override
  bool shouldRepaint(ParticlePainter oldDelegate) =>
      oldDelegate.particles != particles || oldDelegate.seconds != seconds;
}
