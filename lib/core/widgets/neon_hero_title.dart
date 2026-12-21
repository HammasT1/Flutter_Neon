import 'package:flutter/material.dart';

/// A title that flies between pages, morphing its size, glow and alignment
/// from one style to the other on the way.
class NeonHeroTitle extends StatelessWidget {
  const NeonHeroTitle({
    super.key,
    required this.tag,
    required this.text,
    required this.style,
    this.alignment = Alignment.centerLeft,
  });

  final Object tag;
  final String text;
  final TextStyle style;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: ('neon-title', tag),
      flightShuttleBuilder: _shuttle,
      child: _HeroText(text: text, style: style, alignment: alignment),
    );
  }

  static Widget _shuttle(
    BuildContext flightContext,
    Animation<double> animation,
    HeroFlightDirection direction,
    BuildContext fromHeroContext,
    BuildContext toHeroContext,
  ) {
    final from = (fromHeroContext.widget as Hero).child as _HeroText;
    final to = (toHeroContext.widget as Hero).child as _HeroText;

    // On pop the animation runs 1 -> 0 with the heroes swapped, so map both
    // directions onto the same start (pushed-from) and end (pushed-to) styles.
    final start = direction == HeroFlightDirection.push ? from : to;
    final end = direction == HeroFlightDirection.push ? to : from;

    return Material(
      type: MaterialType.transparency,
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, _) {
          final t = animation.value;
          return _HeroText(
            text: end.text,
            style: TextStyle.lerp(start.style, end.style, t)!,
            alignment: Alignment.lerp(start.alignment, end.alignment, t)!,
          );
        },
      ),
    );
  }
}

class _HeroText extends StatelessWidget {
  const _HeroText({
    required this.text,
    required this.style,
    required this.alignment,
  });

  final String text;
  final TextStyle style;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: alignment,
      child: Text(text, maxLines: 1, softWrap: false, style: style),
    );
  }
}
