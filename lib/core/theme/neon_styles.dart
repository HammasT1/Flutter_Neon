import 'package:flutter/material.dart';

class NeonStyles {
  static const Color primaryNeon = Colors.cyanAccent;
  static final Color secondaryNeon = Colors.pinkAccent;

  static List<BoxShadow> neonGlow(Color color) => [
    BoxShadow(color: color.withOpacity(0.5), blurRadius: 20, spreadRadius: 2),
    BoxShadow(color: color, blurRadius: 40, spreadRadius: 5),
  ];
}
