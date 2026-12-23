import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/theme/app_theme.dart';
import 'features/neon_animations/presentation/pages/animation_gallery_page.dart';
import 'features/neon_animations/presentation/pages/liquid_energy_screen.dart';
import 'features/neon_animations/presentation/pages/neon_background_screen.dart';
import 'features/neon_animations/presentation/pages/neon_button_screen.dart';
import 'features/neon_animations/presentation/pages/neon_glass_card_screen.dart';
import 'features/neon_animations/presentation/pages/neon_particle_screen.dart';
import 'features/neon_animations/presentation/pages/neon_ring_screen.dart';
import 'features/neon_animations/presentation/pages/neon_scan_screen.dart';
import 'features/neon_animations/presentation/pages/neon_wave_screen.dart';
import 'features/neon_animations/presentation/pages/swipeable_cards_screen.dart';

void main() {
  configureFonts();
  runApp(const ProviderScope(child: MyApp()));
}

/// Fonts ship in assets/google_fonts, so never download them at runtime, and
/// list their licenses on the app's license page.
void configureFonts() {
  GoogleFonts.config.allowRuntimeFetching = false;
  LicenseRegistry.addLicense(() async* {
    for (final font in const ['orbitron', 'exo2', 'jetbrainsmono']) {
      final license = await rootBundle.loadString(
        'assets/google_fonts/OFL-$font.txt',
      );
      yield LicenseEntryWithLineBreaks(['google_fonts'], license);
    }
  });
}

/// Every named route in the app. Each tile in the demo catalog opens one.
final Map<String, WidgetBuilder> appRoutes = {
  '/': (context) => const AnimationGalleryPage(),
  '/buttons': (context) => const NeonButtonScreen(),
  '/cards': (context) => const NeonGlassCardScreen(),
  '/scan': (context) => const NeonScanScreen(),
  '/energy': (context) => const LiquidEnergyScreen(),
  '/swipeable': (context) => const SwipeableCardsScreen(),
  '/particles': (context) => const NeonParticleScreen(),
  '/waves': (context) => const NeonWaveScreen(),
  '/rings': (context) => const NeonRingScreen(),
  '/void': (context) => const NeonBackgroundScreen(),
};

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Neon Lab',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      initialRoute: '/',
      routes: appRoutes,
    );
  }
}
