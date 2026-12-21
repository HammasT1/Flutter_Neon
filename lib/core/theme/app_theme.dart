import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'neon_styles.dart';

class AppTheme {
  AppTheme._();

  static ThemeData dark() {
    final base = ThemeData(brightness: Brightness.dark, useMaterial3: true);
    final body = GoogleFonts.exo2TextTheme(base.textTheme);
    final display = GoogleFonts.orbitronTextTheme(base.textTheme);

    final textTheme = body
        .copyWith(
          displayLarge: display.displayLarge,
          displayMedium: display.displayMedium,
          displaySmall: display.displaySmall,
          headlineLarge: display.headlineLarge,
          headlineMedium: display.headlineMedium,
          headlineSmall: display.headlineSmall,
          titleLarge: display.titleLarge,
          labelLarge: display.labelLarge,
        )
        .apply(
          bodyColor: NeonColors.textPrimary,
          displayColor: NeonColors.textPrimary,
        );

    return base.copyWith(
      scaffoldBackgroundColor: NeonColors.background,
      colorScheme: const ColorScheme.dark(
        primary: NeonColors.cyan,
        onPrimary: NeonColors.background,
        secondary: NeonColors.pink,
        onSecondary: NeonColors.background,
        tertiary: NeonColors.purple,
        surface: NeonColors.surface,
        onSurface: NeonColors.textPrimary,
        error: NeonColors.red,
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        foregroundColor: NeonColors.textPrimary,
        titleTextStyle: NeonStyles.display(size: 16, spacing: 4),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: NeonColors.surface,
        elevation: 0,
        contentTextStyle: NeonStyles.display(
          size: 12,
          color: NeonColors.cyan,
          spacing: 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: NeonColors.cyan.withValues(alpha: 0.6)),
        ),
      ),
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          for (final platform in TargetPlatform.values)
            platform: const NeonPageTransitionsBuilder(),
        },
      ),
    );
  }
}

/// Fade-and-zoom transition used for every route.
class NeonPageTransitionsBuilder extends PageTransitionsBuilder {
  const NeonPageTransitionsBuilder();

  static final _fade = CurveTween(curve: Curves.easeOutCubic);
  static final _scale = Tween<double>(
    begin: 0.96,
    end: 1,
  ).chain(CurveTween(curve: Curves.easeOutCubic));

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return FadeTransition(
      opacity: animation.drive(_fade),
      child: ScaleTransition(scale: animation.drive(_scale), child: child),
    );
  }
}
