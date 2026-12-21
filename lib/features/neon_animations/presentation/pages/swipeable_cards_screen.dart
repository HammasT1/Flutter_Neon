import 'package:flutter/material.dart';

import '../../../../core/theme/neon_styles.dart';
import '../../../../core/widgets/glass_panel.dart';
import '../../../../core/widgets/neon_scaffold.dart';
import '../demo_catalog.dart';
import '../widgets/swipeable_neon_card.dart';

class SwipeableCardsScreen extends StatefulWidget {
  const SwipeableCardsScreen({super.key});

  @override
  State<SwipeableCardsScreen> createState() => _SwipeableCardsScreenState();
}

class _SwipeableCardsScreenState extends State<SwipeableCardsScreen> {
  int _currentIndex = 0;
  final List<Map<String, dynamic>> _cards = [
    {
      'title': 'NEON SWIPED',
      'description':
          'Swipe this card in any direction to trigger actions. Feel the neon glow!',
      'color': NeonColors.cyan,
    },
    {
      'title': 'DIGITAL FLOW',
      'description': 'Experience smooth animations with each swipe gesture.',
      'color': NeonColors.pink,
    },
    {
      'title': 'ENERGY PULSE',
      'description': 'The neon glow intensifies as you interact with cards.',
      'color': NeonColors.lime,
    },
    {
      'title': 'VOID SYNC',
      'description': 'Navigate through multiple cards with intuitive gestures.',
      'color': NeonColors.purple,
    },
  ];

  Color get _accent => _cards[_currentIndex]['color'] as Color;

  @override
  Widget build(BuildContext context) {
    return NeonScaffold(
      title: demoFor('/swipeable').title,
      heroTag: '/swipeable',
      accent: _accent,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Center(
                child: SwipeableNeonCard(
                  title: _cards[_currentIndex]['title'],
                  description: _cards[_currentIndex]['description'],
                  neonColor: _accent,
                  onSwipeLeft: () {
                    setState(() {
                      _currentIndex = (_currentIndex + 1) % _cards.length;
                    });
                    _showSwipeMessage('NEXT →');
                  },
                  onSwipeRight: () {
                    setState(() {
                      _currentIndex =
                          (_currentIndex - 1 + _cards.length) % _cards.length;
                    });
                    _showSwipeMessage('← PREV');
                  },
                  onSwipeUp: () {
                    _showSwipeMessage('UP ↑ - FAVORITE');
                  },
                  onSwipeDown: () {
                    _showSwipeMessage('↓ DOWN - DISMISS');
                  },
                ),
              ),
              const SizedBox(height: 48),
              _buildIndicator(),
              const SizedBox(height: 40),
              _buildInstructions(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_cards.length, (index) {
        final active = _currentIndex == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 6),
          width: active ? 28 : 12,
          height: 4,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            color: active ? _accent : Colors.white24,
            boxShadow: active ? NeonStyles.neonGlow(_accent) : null,
          ),
        );
      }),
    );
  }

  Widget _buildInstructions() {
    return GlassPanel(
      accent: _accent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'SWIPE GESTURES',
            style: NeonStyles.display(size: 14, color: _accent),
          ),
          const SizedBox(height: 12),
          _buildGestureRow('← Swipe Left', 'Next Card'),
          _buildGestureRow('→ Swipe Right', 'Previous Card'),
          _buildGestureRow('↑ Swipe Up', 'Favorite'),
          _buildGestureRow('↓ Swipe Down', 'Dismiss'),
        ],
      ),
    );
  }

  Widget _buildGestureRow(String gesture, String action) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            gesture,
            style: textTheme.bodyMedium?.copyWith(
              color: NeonColors.textPrimary,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
            ),
          ),
          Text(
            action,
            style: textTheme.bodyMedium?.copyWith(
              color: NeonColors.textMuted,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  void _showSwipeMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(milliseconds: 800),
        ),
      );
  }
}
