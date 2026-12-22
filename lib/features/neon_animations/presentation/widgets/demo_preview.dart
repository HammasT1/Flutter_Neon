import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/neon_styles.dart';
import '../pages/liquid_energy_screen.dart' show EnergyPainter;
import '../pages/neon_ring_screen.dart' show RingPainter;
import '../pages/neon_wave_screen.dart' show WavePainter;

/// Small looping preview of a demo, shown on its home page tile.
///
/// Stops on a still frame when the system asks for reduced motion. Flutter
/// also pauses it while another page covers the home page.
class DemoPreview extends StatefulWidget {
  const DemoPreview({super.key, required this.route, required this.color});

  final String route;
  final Color color;

  @override
  State<DemoPreview> createState() => _DemoPreviewState();
}

class _DemoPreviewState extends State<DemoPreview>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  );

  late final List<_Dot> _dots = _Dot.generate(
    math.Random(widget.route.hashCode),
    18,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller
        ..stop()
        ..value = 0.3;
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child:
          _painted() ??
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) => _frame(_controller.value),
          ),
    );
  }

  /// Previews drawn by painters, which repaint from [_controller] directly
  /// and so never rebuild. Null for previews made of widgets.
  Widget? _painted() {
    final c = _controller;
    switch (widget.route) {
      case '/rings':
        return _scaled(
          300,
          300,
          CustomPaint(painter: RingPainter(animation: c)),
        );
      case '/energy':
        return _scaled(250, 250, CustomPaint(painter: EnergyPainter(c)));
      case '/waves':
        return _scaled(
          300,
          240,
          Column(
            children: [
              for (final c in const [
                NeonColors.cyan,
                NeonColors.pink,
                NeonColors.lime,
              ])
                Expanded(
                  child: CustomPaint(
                    painter: WavePainter(animation: _controller, color: c),
                    size: Size.infinite,
                  ),
                ),
            ],
          ),
        );
      case '/particles':
        return CustomPaint(
          painter: _DotsPainter(_dots, c, falling: false),
          size: Size.infinite,
        );
      case '/void':
        return CustomPaint(
          painter: _DotsPainter(_dots, c, falling: true, color: widget.color),
          size: Size.infinite,
        );
      default:
        return null;
    }
  }

  /// Previews built from widgets, rebuilt each frame at time [t].
  Widget _frame(double t) {
    final color = widget.color;
    switch (widget.route) {
      case '/buttons':
        return Center(child: _pulseButton(t, color));
      case '/cards':
        return Center(child: _tiltCard(t, color));
      case '/swipeable':
        return Center(child: _swipeStack(t, color));
      case '/scan':
        return Center(child: _scanner(t, color));
      default:
        return const SizedBox.shrink();
    }
  }

  /// Draws a full-size demo painter and scales it down to fit the tile.
  Widget _scaled(double width, double height, Widget child) => Padding(
    padding: const EdgeInsets.all(6),
    child: FittedBox(
      child: SizedBox(width: width, height: height, child: child),
    ),
  );

  Widget _pulseButton(double t, Color color) {
    // Two pulses per loop, matching the demo's 2 second breathing glow.
    final glow = 0.5 + 0.5 * math.sin(t * 4 * math.pi);
    return Container(
      width: 84,
      height: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: NeonColors.background,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.5),
            blurRadius: 2 + 12 * glow,
            spreadRadius: 4 * glow,
          ),
        ],
      ),
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _tiltCard(double t, Color color) {
    final angle = t * 2 * math.pi;
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.003)
        ..rotateY(math.sin(angle) * 0.6)
        ..rotateX(math.cos(angle) * 0.2),
      child: _miniCard(color, width: 88, height: 54),
    );
  }

  Widget _swipeStack(double t, Color color) {
    final swing = math.sin(t * 2 * math.pi);
    return SizedBox(
      width: 120,
      height: 70,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.translate(
            offset: const Offset(0, 6),
            child: Transform.scale(
              scale: 0.9,
              child: _miniCard(NeonColors.pink, width: 70, height: 50),
            ),
          ),
          Transform.translate(
            offset: Offset(swing * 22, 0),
            child: Transform.rotate(
              angle: swing * 0.12,
              child: _miniCard(color, width: 70, height: 50),
            ),
          ),
        ],
      ),
    );
  }

  Widget _scanner(double t, Color color) {
    const width = 90.0;
    const height = 56.0;
    const line = 3.0;
    final sweep = 0.5 + 0.5 * math.sin(t * 4 * math.pi);
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        children: [
          Positioned.fill(
            child: _miniCard(color, width: width, height: height),
          ),
          Positioned(
            left: 4,
            right: 4,
            top: 4 + (height - 8 - line) * sweep,
            child: Container(
              height: line,
              decoration: BoxDecoration(
                color: color,
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.8),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniCard(
    Color color, {
    required double width,
    required double height,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withValues(alpha: 0.35),
            color.withValues(alpha: 0.08),
          ],
        ),
        border: Border.all(color: color.withValues(alpha: 0.8)),
        boxShadow: NeonStyles.neonGlow(color, intensity: 0.6),
      ),
    );
  }
}

class _Dot {
  const _Dot(this.x, this.y, this.speed, this.size, this.color);

  final double x;
  final double y;
  final int speed;
  final double size;
  final Color color;

  static List<_Dot> generate(math.Random random, int count) => List.generate(
    count,
    (_) => _Dot(
      random.nextDouble(),
      random.nextDouble(),
      1 + random.nextInt(3),
      1 + random.nextDouble() * 1.5,
      const [
        NeonColors.cyan,
        NeonColors.pink,
        NeonColors.lime,
        NeonColors.purple,
      ][random.nextInt(4)],
    ),
  );
}

/// Glowing dots that either drift sideways (particles) or fall (stars).
/// Speeds are whole numbers so every dot is back in place when the loop ends.
class _DotsPainter extends CustomPainter {
  _DotsPainter(this.dots, this.animation, {required this.falling, this.color})
    : super(repaint: animation);

  final List<_Dot> dots;
  final Animation<double> animation;
  final bool falling;
  final Color? color;

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final glow = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3);
    final core = Paint()..color = Colors.white;

    for (final dot in dots) {
      final double x;
      final double y;
      if (falling) {
        x = dot.x;
        y = (dot.y + progress * dot.speed) % 1.0;
      } else {
        final direction = dot.y > 0.5 ? 1 : -1;
        x = (dot.x + progress * dot.speed * direction) % 1.0;
        y =
            dot.y +
            0.05 * math.sin(progress * 2 * math.pi * dot.speed + dot.x * 6);
      }
      final center = Offset(x * size.width, y * size.height);
      glow.color = (color ?? dot.color).withValues(alpha: 0.7);
      canvas.drawCircle(center, dot.size * 2, glow);
      canvas.drawCircle(center, dot.size * 0.6, core);
    }
  }

  @override
  bool shouldRepaint(_DotsPainter oldDelegate) =>
      oldDelegate.animation != animation || oldDelegate.color != color;
}
