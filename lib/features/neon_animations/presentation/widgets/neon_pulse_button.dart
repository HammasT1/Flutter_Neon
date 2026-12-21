import 'package:flutter/material.dart';

import '../../../../core/theme/neon_styles.dart';

class NeonPulseButton extends StatefulWidget {
  final String label;
  final Color color;
  const NeonPulseButton({super.key, required this.label, required this.color});

  @override
  State<NeonPulseButton> createState() => _NeonPulseButtonState();
}

class _NeonPulseButtonState extends State<NeonPulseButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _pulse = Tween<double>(
      begin: 2,
      end: 15,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulse,
      builder: (context, child) => DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: widget.color.withValues(alpha: 0.5),
              blurRadius: _pulse.value,
              spreadRadius: _pulse.value / 2,
            ),
          ],
        ),
        child: child,
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: NeonColors.background,
          foregroundColor: widget.color,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          side: BorderSide(color: widget.color, width: 1.5),
        ),
        onPressed: () {},
        child: Text(
          widget.label,
          style: NeonStyles.display(
            size: 13,
            color: widget.color,
            spacing: 3,
          ).copyWith(shadows: NeonStyles.textGlow(widget.color)),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
