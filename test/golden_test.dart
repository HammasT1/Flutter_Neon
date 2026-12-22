@Tags(['golden'])
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_utils.dart';

/// Screenshot tests. When a UI change is intended, refresh the images with:
///   flutter test --update-goldens
/// and review the changed PNGs in test/goldens/ before committing.
void main() {
  testWidgets('home page', (tester) async {
    await pumpApp(tester);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/home.png'),
    );
  });

  // Demos whose frames depend only on the clock. Swipe Cards is left out:
  // its frosted glass texture is an image that loads outside the test clock.
  for (final route in [
    '/buttons',
    '/rings',
    '/waves',
    '/energy',
    '/scan',
    '/particles',
    '/void',
  ]) {
    testWidgets('demo $route', (tester) async {
      await pumpApp(tester);
      await openRoute(tester, route);
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/demo_${route.substring(1)}.png'),
      );
    });
  }
}
