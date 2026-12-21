import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// The app-wide neon palette. Use these instead of Material accent colors so
/// every screen shares the same tones.
class NeonColors {
  NeonColors._();

  static const Color background = Color(0xFF05060B);
  static const Color surface = Color(0xFF0D0F1A);

  static const Color cyan = Color(0xFF00F0FF);
  static const Color pink = Color(0xFFFF2BD6);
  static const Color purple = Color(0xFF9D4DFF);
  static const Color blue = Color(0xFF3B7BFF);
  static const Color lime = Color(0xFFB6FF3B);
  static const Color green = Color(0xFF39FF88);
  static const Color orange = Color(0xFFFF9F1C);
  static const Color red = Color(0xFFFF3B5C);
  static const Color yellow = Color(0xFFFFE14D);

  static const Color textPrimary = Color(0xFFE9F1FF);
  static const Color textMuted = Color(0xFF8A93B2);
}

class NeonStyles {
  NeonStyles._();

  static const Color primaryNeon = NeonColors.cyan;
  static const Color secondaryNeon = NeonColors.pink;

  /// Soft outer glow for boxes. [intensity] runs from 0 (none) to 1 (full).
  static List<BoxShadow> neonGlow(Color color, {double intensity = 1}) {
    final i = intensity.clamp(0.0, 1.0);
    return [
      BoxShadow(color: color.withValues(alpha: 0.35 * i), blurRadius: 16),
      BoxShadow(
        color: color.withValues(alpha: 0.18 * i),
        blurRadius: 36,
        spreadRadius: 2,
      ),
    ];
  }

  /// Glow for text, applied through [TextStyle.shadows].
  static List<Shadow> textGlow(Color color) => [
    Shadow(color: color.withValues(alpha: 0.9), blurRadius: 10),
    Shadow(color: color.withValues(alpha: 0.5), blurRadius: 24),
  ];

  /// Orbitron heading style, for titles and labels.
  static TextStyle display({
    double size = 16,
    Color color = NeonColors.textPrimary,
    FontWeight weight = FontWeight.w700,
    double spacing = 3,
  }) => GoogleFonts.orbitron(
    fontSize: size,
    color: color,
    fontWeight: weight,
    letterSpacing: spacing,
  );
}
