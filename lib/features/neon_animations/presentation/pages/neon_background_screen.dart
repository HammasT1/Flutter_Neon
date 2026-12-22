import 'dart:math';

import 'package:flutter/material.dart';

import '../../../../core/theme/neon_styles.dart';
import '../../../../core/widgets/neon_scaffold.dart';
import '../demo_catalog.dart';

class NeonBackgroundScreen extends StatefulWidget {
  const NeonBackgroundScreen({super.key});

  @override
  State<NeonBackgroundScreen> createState() => _NeonBackgroundScreenState();
}

class _NeonBackgroundScreenState extends State<NeonBackgroundScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 10),
  )..repeat();

  // A fixed seed gives the same starfield every time, which lets screenshot
  // tests cover this screen.
  final Random _random = Random(7);

  // Speed is a whole number so every star lines up again when the controller
  // loops, which keeps the animation seamless.
  late final List<_Star> _stars = List.generate(
    70,
    (_) => _Star(
      x: _random.nextDouble(),
      y: _random.nextDouble(),
      speed: 1 + _random.nextInt(3),
    ),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent = demoFor('/void').color;
    return NeonScaffold(
      title: demoFor('/void').title,
      heroTag: '/void',
      accent: accent,
      body: Stack(
        children: [
          Positioned.fill(
            child: RepaintBoundary(
              child: CustomPaint(
                painter: _StarPainter(_stars, _controller, accent),
              ),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'DRIVING INTO THE VOID',
                textAlign: TextAlign.center,
                style: NeonStyles.display(
                  size: 20,
                  color: NeonColors.textPrimary.withValues(alpha: 0.35),
                  spacing: 5,
                ).copyWith(shadows: NeonStyles.textGlow(accent)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Star {
  const _Star({required this.x, required this.y, required this.speed});

  final double x;
  final double y;
  final int speed;
}

class _StarPainter extends CustomPainter {
  _StarPainter(this.stars, this.animation, this.accent)
    : super(repaint: animation);

  final List<_Star> stars;
  final Animation<double> animation;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final glow = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);
    final core = Paint()..color = Colors.white;

    for (final star in stars) {
      final y = (star.y + animation.value * star.speed) % 1.0 * size.height;
      final center = Offset(star.x * size.width, y);

      // Faster stars are "closer": bigger and brighter.
      glow.color = accent.withValues(alpha: 0.25 + 0.25 * star.speed);
      canvas.drawCircle(center, 1.0 + star.speed, glow);
      canvas.drawCircle(center, 0.5 + star.speed * 0.4, core);
    }
  }

  @override
  bool shouldRepaint(_StarPainter oldDelegate) =>
      oldDelegate.accent != accent ||
      oldDelegate.stars != stars ||
      oldDelegate.animation != animation;
}
