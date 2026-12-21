import 'package:flutter/material.dart';

import '../theme/neon_styles.dart';

/// Translucent panel with a neon border. [glow] runs from 0 to 1 and animates
/// when it changes.
class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    required this.child,
    this.accent = NeonColors.cyan,
    this.padding = const EdgeInsets.all(20),
    this.radius = 18,
    this.glow = 0,
  });

  final Widget child;
  final Color accent;
  final EdgeInsetsGeometry padding;
  final double radius;
  final double glow;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accent.withValues(alpha: 0.10 + 0.06 * glow),
            NeonColors.surface.withValues(alpha: 0.75),
          ],
        ),
        border: Border.all(
          color: accent.withValues(alpha: 0.30 + 0.45 * glow),
          width: 1.2,
        ),
        boxShadow: NeonStyles.neonGlow(accent, intensity: glow),
      ),
      child: child,
    );
  }
}

/// Short explanatory caption shown under a demo.
class NeonCaption extends StatelessWidget {
  const NeonCaption(this.text, {super.key, this.accent = NeonColors.cyan});

  final String text;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      accent: accent,
      radius: 14,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: accent,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
