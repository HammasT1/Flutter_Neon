import 'package:flutter/material.dart';
import 'package:glass_kit/glass_kit.dart';

import '../../../../core/theme/neon_styles.dart';

class SwipeableNeonCard extends StatefulWidget {
  final String title;
  final String description;
  final Color neonColor;
  final VoidCallback? onSwipeLeft;
  final VoidCallback? onSwipeRight;
  final VoidCallback? onSwipeUp;
  final VoidCallback? onSwipeDown;

  const SwipeableNeonCard({
    super.key,
    required this.title,
    required this.description,
    this.neonColor = NeonColors.cyan,
    this.onSwipeLeft,
    this.onSwipeRight,
    this.onSwipeUp,
    this.onSwipeDown,
  });

  @override
  State<SwipeableNeonCard> createState() => _SwipeableNeonCardState();
}

class _SwipeableNeonCardState extends State<SwipeableNeonCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;
  late Animation<double> _rotationAnimation;
  Offset _dragOffset = Offset.zero;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _offsetAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleSwipe(DragEndDetails details) {
    final velocity = details.velocity.pixelsPerSecond;
    final distance = velocity.distance;

    if (distance > 500) {
      // Horizontal swipe
      if (velocity.dx > 0) {
        widget.onSwipeRight?.call();
        _animateSwipe(const Offset(1, 0), 0.3);
      } else if (velocity.dx < 0) {
        widget.onSwipeLeft?.call();
        _animateSwipe(const Offset(-1, 0), -0.3);
      }
      // Vertical swipe
      else if (velocity.dy > 0) {
        widget.onSwipeDown?.call();
        _animateSwipe(const Offset(0, 1), 0.2);
      } else if (velocity.dy < 0) {
        widget.onSwipeUp?.call();
        _animateSwipe(const Offset(0, -1), -0.2);
      }
    }

    // Reset position
    _dragOffset = Offset.zero;
    setState(() => _isDragging = false);
  }

  void _animateSwipe(Offset endOffset, double rotation) {
    _offsetAnimation = Tween<Offset>(
      begin: _dragOffset,
      end: endOffset * 300,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _rotationAnimation = Tween<double>(
      begin: 0,
      end: rotation,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward().then((_) {
      _controller.reset();
      _dragOffset = Offset.zero;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: (details) {
        setState(() {
          _isDragging = true;
          _dragOffset += details.delta / 100;
        });
      },
      onPanEnd: _handleSwipe,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform(
            transform: Matrix4.identity()
              ..translateByDouble(
                (_dragOffset.dx + _offsetAnimation.value.dx) * 100,
                (_dragOffset.dy + _offsetAnimation.value.dy) * 100,
                0,
                1,
              )
              ..rotateZ(_rotationAnimation.value),
            alignment: Alignment.center,
            child: Container(
              decoration: BoxDecoration(
                // Match the card's corners so the glow isn't a square.
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  if (_isDragging)
                    BoxShadow(
                      color: widget.neonColor.withValues(alpha: 0.8),
                      blurRadius: 20,
                      spreadRadius: 2,
                    )
                  else
                    BoxShadow(
                      color: widget.neonColor.withValues(alpha: 0.4),
                      blurRadius: 10,
                      spreadRadius: 1,
                    ),
                ],
              ),
              child: GlassContainer.frostedGlass(
                height: 280,
                width: 320,
                borderRadius: BorderRadius.circular(20),
                borderWidth: 2.5,
                borderColor: widget.neonColor.withValues(alpha: 0.7),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style:
                            NeonStyles.display(
                              size: 22,
                              color: widget.neonColor,
                            ).copyWith(
                              shadows: NeonStyles.textGlow(widget.neonColor),
                            ),
                      ),
                      Text(
                        widget.description,
                        style: const TextStyle(
                          fontSize: 15,
                          letterSpacing: 0.5,
                          color: NeonColors.textPrimary,
                          height: 1.6,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _swipeHint('← Left', widget.neonColor),
                          _swipeHint('Right →', widget.neonColor),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _swipeHint(String text, Color color) {
    return Chip(
      label: Text(
        text,
        style: TextStyle(fontSize: 10, color: color, letterSpacing: 1),
      ),
      backgroundColor: color.withValues(alpha: 0.1),
      side: BorderSide(color: color.withValues(alpha: 0.5)),
    );
  }
}
