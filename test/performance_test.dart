import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:flutter_neon/features/neon_animations/presentation/demo_catalog.dart';
import 'package:flutter_neon/features/neon_animations/presentation/pages/neon_particle_screen.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_utils.dart';

/// Counts widget rebuilds over one second of animation at 60 fps.
Future<int> rebuildsPerSecond(WidgetTester tester) async {
  var rebuilds = 0;
  debugOnRebuildDirtyWidget = (_, _) => rebuilds++;
  addTearDown(() => debugOnRebuildDirtyWidget = null);
  for (var frame = 0; frame < 60; frame++) {
    await tester.pump(const Duration(microseconds: 16667));
  }
  debugOnRebuildDirtyWidget = null;
  return rebuilds;
}

void main() {
  group('animating without rebuilding widgets', () {
    // These screens animate by repainting from a listenable. Rebuilding
    // widgets every frame would redo layout for the whole page, so the
    // budget is zero.
    const routes = [
      '/cards',
      '/swipeable',
      '/energy',
      '/particles',
      '/waves',
      '/rings',
      '/void',
    ];

    for (final route in routes) {
      testWidgets('${demoFor(route).title} rebuilds nothing per frame', (
        tester,
      ) async {
        await pumpApp(tester);
        await openRoute(tester, route);
        expect(await rebuildsPerSecond(tester), 0);
      });
    }

    testWidgets('home rebuilds only the widget-based previews', (tester) async {
      await pumpApp(tester);
      // About 13 small widgets a frame today, from the button, card, swipe
      // and scanner previews. Painter previews must not add to it.
      expect(await rebuildsPerSecond(tester), lessThan(900));
    });
  });

  group('Particle', () {
    const area = Size(400, 800);
    const particle = Particle(
      x: 0.5,
      y: 0.5,
      vx: 100,
      vy: -60,
      size: 2,
      color: Color(0xFFFFFFFF),
    );

    test('moves by its speed in pixels per second', () {
      expect(particle.positionAt(0, area), const Offset(200, 400));
      expect(particle.positionAt(1, area), const Offset(300, 340));
    });

    test('wraps around the edges of the area', () {
      // 200 + 100 * 3 = 500 -> 100; 400 - 60 * 10 = -200 -> 600.
      expect(particle.positionAt(3, area).dx, closeTo(100, 1e-9));
      expect(particle.positionAt(10, area).dy, closeTo(600, 1e-9));
    });

    test('stays inside the area at any time', () {
      final field = Particle.field(math.Random(1), 50);
      for (final p in field) {
        for (final t in [0.0, 0.7, 12.3, 999.9]) {
          final pos = p.positionAt(t, area);
          expect(pos.dx, inInclusiveRange(0, area.width));
          expect(pos.dy, inInclusiveRange(0, area.height));
        }
      }
    });

    test('fills the whole screen, not a fixed 400x800 area', () {
      const wide = Size(1200, 900);
      final field = Particle.field(math.Random(1), 50);
      final xs = field.map((p) => p.positionAt(0, wide).dx);
      expect(xs.reduce(math.max), greaterThan(800));
    });
  });
}
