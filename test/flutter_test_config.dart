import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

/// Runs before every test file.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();

  // Fonts come from assets/google_fonts, so tests never touch the network.
  GoogleFonts.config.allowRuntimeFetching = false;

  // Tests don't load the Material icon font by default, so icons would show
  // as empty boxes in golden images.
  await (FontLoader(
    'MaterialIcons',
  )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();

  await testMain();
}
