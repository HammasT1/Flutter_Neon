import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../widgets/neon_glass_card.dart';

class NeonScanScreen extends StatelessWidget {
  const NeonScanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("BIO-SCANNER"),
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            const NeonGlassCard(), // Reusing our tilt card
            // The Scanning Laser Line
            Container(
                  width: 340,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.greenAccent,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.greenAccent.withOpacity(0.8),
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
                  const Text(
                        "ANALYZING ENCRYPTION...",
                        style: TextStyle(
                          color: Colors.greenAccent,
                          fontSize: 12,
                        ),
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
