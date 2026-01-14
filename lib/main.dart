import 'package:flutter/material.dart';
import 'package:flutter_neon/features/neon_animations/presentation/pages/liquid_energy_screen.dart';
import 'package:flutter_neon/features/neon_animations/presentation/pages/neon_scan_screen.dart';
import 'package:flutter_neon/features/neon_animations/presentation/pages/neon_particle_screen.dart';
import 'package:flutter_neon/features/neon_animations/presentation/pages/neon_wave_screen.dart';
import 'package:flutter_neon/features/neon_animations/presentation/pages/neon_ring_screen.dart';
import 'package:flutter_neon/features/neon_animations/presentation/widgets/neon_glass_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'features/neon_animations/presentation/pages/animation_gallery_page.dart';
import 'features/neon_animations/presentation/pages/neon_button_screen.dart';
import 'features/neon_animations/presentation/pages/swipeable_cards_screen.dart';

void main() => runApp(const ProviderScope(child: MyApp()));

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Neon Animations",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        textTheme: GoogleFonts.orbitronTextTheme(Theme.of(context).textTheme),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const AnimationGalleryPage(),
        '/buttons': (context) => const NeonButtonScreen(),
        '/cards': (context) => const NeonGlassCard(),
        '/scan': (context) => const NeonScanScreen(),
        '/energy': (context) => const LiquidEnergyScreen(),
        '/swipeable': (context) => const SwipeableCardsScreen(),
        '/particles': (context) => const NeonParticleScreen(),
        '/waves': (context) => const NeonWaveScreen(),
        '/rings': (context) => const NeonRingScreen(),
      },
    );
  }
}
