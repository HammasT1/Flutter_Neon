import 'package:flutter/material.dart';
import 'package:glass_kit/glass_kit.dart';

import '../../../../core/theme/neon_styles.dart';

class NeonGlassCard extends StatefulWidget {
  const NeonGlassCard({super.key});
  @override
  State<NeonGlassCard> createState() => _NeonGlassCardState();
}

class _NeonGlassCardState extends State<NeonGlassCard>
    with SingleTickerProviderStateMixin {
  double rx = 0, ry = 0;
  double swipeX = 0;
  late AnimationController _animationController;
  late Animation<double> _swipeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _swipeAnimation = Tween<double>(begin: 0, end: 0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleSwipe(DragEndDetails details) {
    final velocity = details.velocity.pixelsPerSecond.dx;
    if (velocity.abs() > 500) {
      // Animate swipe
      _swipeAnimation = Tween<double>(begin: swipeX, end: velocity > 0 ? 1 : -1)
          .animate(
            CurvedAnimation(
              parent: _animationController,
              curve: Curves.easeOut,
            ),
          );
      _animationController.forward().then((_) {
        _animationController.reset();
        setState(() => swipeX = 0);
      });
    } else {
      // Snap back if swipe wasn't strong enough
      setState(() => swipeX = 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onPanUpdate: (d) => setState(() {
          ry += d.delta.dx / 100;
          rx -= d.delta.dy / 100;
          swipeX = d.delta.dx / 200;
        }),
        onPanEnd: _handleSwipe,
        child: AnimatedBuilder(
          animation: _swipeAnimation,
          builder: (context, child) {
            return Transform(
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.002)
                ..rotateX(rx)
                ..rotateY(ry + _swipeAnimation.value * 0.5),
              alignment: Alignment.center,
              child: Container(
                decoration: BoxDecoration(
                  // Match the card's corners so the glow isn't a square.
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: NeonColors.cyan.withValues(
                        alpha: 0.3 + (_swipeAnimation.value.abs() * 0.4),
                      ),
                      blurRadius: 15 + (_swipeAnimation.value.abs() * 10),
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: GlassContainer.frostedGlass(
                  height: 200,
                  width: 320,
                  borderRadius: BorderRadius.circular(20),
                  borderWidth: 2,
                  borderColor: NeonColors.cyan.withValues(alpha: 0.5),
                  child: Center(
                    child: Text(
                      "NEON CORE",
                      style: NeonStyles.display(
                        size: 24,
                        spacing: 5,
                      ).copyWith(shadows: NeonStyles.textGlow(NeonColors.cyan)),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
