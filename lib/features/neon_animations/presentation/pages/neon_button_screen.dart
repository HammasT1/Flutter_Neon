import 'package:flutter/material.dart';

import '../../../../core/theme/neon_styles.dart';
import '../../../../core/widgets/glass_panel.dart';
import '../../../../core/widgets/neon_scaffold.dart';
import '../demo_catalog.dart';
import '../widgets/neon_pulse_button.dart';

class NeonButtonScreen extends StatelessWidget {
  const NeonButtonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final accent = demoFor('/buttons').color;
    return NeonScaffold(
      title: demoFor('/buttons').title,
      heroTag: '/buttons',
      accent: accent,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const NeonPulseButton(
              label: 'SYSTEM START',
              color: NeonColors.cyan,
            ),
            const SizedBox(height: 28),
            const NeonPulseButton(label: 'EMERGENCY', color: NeonColors.red),
            const SizedBox(height: 56),
            NeonCaption('The glow breathes on a 2 second loop', accent: accent),
          ],
        ),
      ),
    );
  }
}
