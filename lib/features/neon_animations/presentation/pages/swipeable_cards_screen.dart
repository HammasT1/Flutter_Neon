import 'package:flutter/material.dart';
import 'package:flutter_neon/features/neon_animations/presentation/widgets/swipeable_neon_card.dart';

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
      'color': Colors.cyanAccent,
    },
    {
      'title': 'DIGITAL FLOW',
      'description': 'Experience smooth animations with each swipe gesture.',
      'color': Colors.pinkAccent,
    },
    {
      'title': 'ENERGY PULSE',
      'description': 'The neon glow intensifies as you interact with cards.',
      'color': Colors.limeAccent,
    },
    {
      'title': 'VOID SYNC',
      'description': 'Navigate through multiple cards with intuitive gestures.',
      'color': Colors.purpleAccent,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SWIPEABLE CARDS'), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Center(
                child: SwipeableNeonCard(
                  title: _cards[_currentIndex]['title'],
                  description: _cards[_currentIndex]['description'],
                  neonColor: _cards[_currentIndex]['color'],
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
              const SizedBox(height: 60),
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
      children: List.generate(
        _cards.length,
        (index) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 8),
          width: _currentIndex == index ? 24 : 12,
          height: 4,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            color: _currentIndex == index ? Colors.cyanAccent : Colors.white30,
          ),
        ),
      ),
    );
  }

  Widget _buildInstructions() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.cyanAccent.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(15),
        color: Colors.white.withOpacity(0.03),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'SWIPE GESTURES',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              color: Colors.cyanAccent,
            ),
          ),
          const SizedBox(height: 15),
          _buildGestureRow('← Swipe Left', 'Next Card'),
          _buildGestureRow('→ Swipe Right', 'Previous Card'),
          _buildGestureRow('↑ Swipe Up', 'Favorite'),
          _buildGestureRow('↓ Swipe Down', 'Dismiss'),
        ],
      ),
    );
  }

  Widget _buildGestureRow(String gesture, String action) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            gesture,
            style: const TextStyle(
              color: Colors.pinkAccent,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          Text(
            action,
            style: const TextStyle(color: Colors.white70, letterSpacing: 1),
          ),
        ],
      ),
    );
  }

  void _showSwipeMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold),
        ),
        duration: const Duration(milliseconds: 800),
        backgroundColor: Colors.cyanAccent.withOpacity(0.8),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
