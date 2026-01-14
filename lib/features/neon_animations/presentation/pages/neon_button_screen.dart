import 'package:flutter/material.dart';
import '../widgets/neon_pulse_button.dart';

class NeonButtonScreen extends StatelessWidget {
  const NeonButtonScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("PULSE BUTTONS")),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            NeonPulseButton(label: "SYSTEM START", color: Colors.cyanAccent),
            SizedBox(height: 20),
            NeonPulseButton(label: "EMERGENCY", color: Colors.redAccent),
          ],
        ),
      ),
    );
  }
}