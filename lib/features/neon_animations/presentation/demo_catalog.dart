import 'package:flutter/material.dart';

import '../../../core/theme/neon_styles.dart';

class NeonDemo {
  const NeonDemo({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
    required this.color,
    required this.sources,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  final Color color;

  /// The demo's source files, relative to the presentation folder, with the
  /// effect itself first. Shown by the "View code" sheet.
  final List<String> sources;
}

/// Every demo shown on the home page, in display order.
const List<NeonDemo> neonDemos = [
  NeonDemo(
    title: 'Pulse Buttons',
    subtitle: 'Buttons with a breathing glow',
    icon: Icons.ads_click,
    route: '/buttons',
    color: NeonColors.red,
    sources: [
      'widgets/neon_pulse_button.dart',
      'pages/neon_button_screen.dart',
    ],
  ),
  NeonDemo(
    title: 'Glass Card',
    subtitle: 'Drag to tilt a frosted card in 3D',
    icon: Icons.credit_card,
    route: '/cards',
    color: NeonColors.blue,
    sources: [
      'widgets/neon_glass_card.dart',
      'pages/neon_glass_card_screen.dart',
    ],
  ),
  NeonDemo(
    title: 'Swipe Cards',
    subtitle: 'Flick cards in four directions',
    icon: Icons.touch_app,
    route: '/swipeable',
    color: NeonColors.cyan,
    sources: [
      'widgets/swipeable_neon_card.dart',
      'pages/swipeable_cards_screen.dart',
    ],
  ),
  NeonDemo(
    title: 'Bio Scanner',
    subtitle: 'Laser sweep over a glass card',
    icon: Icons.qr_code_2,
    route: '/scan',
    color: NeonColors.green,
    sources: ['pages/neon_scan_screen.dart', 'widgets/neon_glass_card.dart'],
  ),
  NeonDemo(
    title: 'Liquid Energy',
    subtitle: 'Orbiting arcs of light',
    icon: Icons.water_drop,
    route: '/energy',
    color: NeonColors.purple,
    sources: ['pages/liquid_energy_screen.dart'],
  ),
  NeonDemo(
    title: 'Particle Field',
    subtitle: 'A drifting field of sparks',
    icon: Icons.blur_on,
    route: '/particles',
    color: NeonColors.orange,
    sources: ['pages/neon_particle_screen.dart'],
  ),
  NeonDemo(
    title: 'Waves',
    subtitle: 'Three sine waves in sync',
    icon: Icons.waves,
    route: '/waves',
    color: NeonColors.lime,
    sources: ['pages/neon_wave_screen.dart'],
  ),
  NeonDemo(
    title: 'Neon Rings',
    subtitle: 'Expanding pulse rings',
    icon: Icons.radio_button_checked,
    route: '/rings',
    color: NeonColors.pink,
    sources: ['pages/neon_ring_screen.dart'],
  ),
  NeonDemo(
    title: 'Void Drift',
    subtitle: 'Stars streaking past at three depths',
    icon: Icons.auto_awesome,
    route: '/void',
    color: NeonColors.yellow,
    sources: ['pages/neon_background_screen.dart'],
  ),
];

NeonDemo demoFor(String route) => neonDemos.firstWhere((d) => d.route == route);
