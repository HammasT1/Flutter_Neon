import 'package:flutter/material.dart';

/// Round, outlined icon button used in the app bar.
class NeonIconButton extends StatelessWidget {
  const NeonIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.accent,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final Color accent;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    // Center keeps the button round: app bar slots are taller than they are
    // wide and would otherwise stretch it into an oval.
    return Center(
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        icon: Icon(icon, size: 16, color: accent),
        style: IconButton.styleFrom(
          backgroundColor: Colors.white.withValues(alpha: 0.05),
          side: BorderSide(color: accent.withValues(alpha: 0.4)),
        ),
      ),
    );
  }
}
