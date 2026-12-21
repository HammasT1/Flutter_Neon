import 'package:flutter/material.dart';

import '../../../core/theme/neon_styles.dart';

class NeonDemo {
  const NeonDemo({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
    required this.color,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  final Color color;
}

/// Every demo shown on the home page, in display order.
const List<NeonDemo> neonDemos = [
  NeonDemo(
    title: 'Pulse Buttons',
    subtitle: 'Buttons with a breathing glow',
    icon: Icons.ads_click,
    route: '/buttons',
    color: NeonColors.red,
  ),
  NeonDemo(
    title: 'Glass Card',
    subtitle: 'Drag to tilt a frosted card in 3D',
    icon: Icons.credit_card,
    route: '/cards',
    color: NeonColors.blue,
  ),
  NeonDemo(
    title: 'Swipe Cards',
    subtitle: 'Flick cards in four directions',
    icon: Icons.touch_app,
    route: '/swipeable',
    color: NeonColors.cyan,
  ),
  NeonDemo(
    title: 'Bio Scanner',
    subtitle: 'Laser sweep over a glass card',
    icon: Icons.qr_code_2,
    route: '/scan',
    color: NeonColors.green,
  ),
  NeonDemo(
    title: 'Liquid Energy',
    subtitle: 'Orbiting arcs of light',
    icon: Icons.water_drop,
    route: '/energy',
    color: NeonColors.purple,
  ),
  NeonDemo(
    title: 'Particle Field',
    subtitle: 'A drifting field of sparks',
    icon: Icons.blur_on,
    route: '/particles',
    color: NeonColors.orange,
  ),
  NeonDemo(
    title: 'Waves',
    subtitle: 'Three sine waves in sync',
    icon: Icons.waves,
    route: '/waves',
    color: NeonColors.lime,
  ),
  NeonDemo(
    title: 'Neon Rings',
    subtitle: 'Expanding pulse rings',
    icon: Icons.radio_button_checked,
    route: '/rings',
    color: NeonColors.pink,
  ),
  NeonDemo(
    title: 'Void Drift',
    subtitle: 'Stars streaking past at three depths',
    icon: Icons.auto_awesome,
    route: '/void',
    color: NeonColors.yellow,
  ),
];

NeonDemo demoFor(String route) => neonDemos.firstWhere((d) => d.route == route);
