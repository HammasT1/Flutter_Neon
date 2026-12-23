import 'package:flutter/material.dart';

import '../../../../core/widgets/glass_panel.dart';
import '../demo_catalog.dart';
import '../widgets/neon_glass_card.dart';
import '../widgets/demo_scaffold.dart';

class NeonGlassCardScreen extends StatelessWidget {
  const NeonGlassCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final accent = demoFor('/cards').color;
    return DemoScaffold(
      route: '/cards',
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const NeonGlassCard(),
            const SizedBox(height: 48),
            NeonCaption('Drag to tilt in 3D. Flick to spin.', accent: accent),
          ],
        ),
      ),
    );
  }
}
