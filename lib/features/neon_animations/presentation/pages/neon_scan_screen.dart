import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/theme/neon_styles.dart';
import '../../../../core/widgets/neon_scaffold.dart';
import '../demo_catalog.dart';
import '../widgets/neon_glass_card.dart';

class NeonScanScreen extends StatelessWidget {
  const NeonScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final accent = demoFor('/scan').color;
    return NeonScaffold(
      title: demoFor('/scan').title,
      heroTag: '/scan',
      accent: accent,
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            const NeonGlassCard(), // Reusing our tilt card
            // The scanning laser line
            Container(
                  width: 340,
                  height: 4,
                  decoration: BoxDecoration(
                    color: accent,
                    boxShadow: [
                      BoxShadow(
                        color: accent.withValues(alpha: 0.8),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                )
                .animate(onPlay: (c) => c.repeat())
                .moveY(
                  begin: -100,
                  end: 100,
                  duration: 2.seconds,
                  curve: Curves.easeInOut,
                )
                .fadeIn(duration: 200.ms)
                .then()
                .fadeOut(delay: 1.8.seconds),

            Positioned(
              bottom: 100,
              child:
                  Text(
                        'ANALYZING ENCRYPTION...',
                        style: NeonStyles.display(
                          size: 12,
                          color: accent,
                          spacing: 3,
                        ).copyWith(shadows: NeonStyles.textGlow(accent)),
                      )
                      .animate(onPlay: (c) => c.repeat())
                      .shimmer(duration: 1.5.seconds),
            ),
          ],
        ),
      ),
    );
  }
}
