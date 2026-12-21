import 'package:flutter_neon/features/neon_animations/presentation/demo_catalog.dart';
import 'package:flutter_neon/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every demo has its own route', () {
    final routes = neonDemos.map((d) => d.route).toList();
    expect(routes.toSet(), hasLength(routes.length));
  });

  test('every demo route is registered in the app', () {
    for (final demo in neonDemos) {
      expect(appRoutes, contains(demo.route), reason: demo.title);
    }
  });

  test('every registered route except home has a tile', () {
    final tileRoutes = neonDemos.map((d) => d.route).toSet();
    expect(appRoutes.keys.where((r) => r != '/').toSet(), tileRoutes);
  });

  test('demoFor finds a demo by route', () {
    expect(demoFor('/rings').title, 'Neon Rings');
  });
}
