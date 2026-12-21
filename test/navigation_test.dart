import 'package:flutter_neon/features/neon_animations/presentation/demo_catalog.dart';
import 'package:flutter_neon/features/neon_animations/presentation/pages/animation_gallery_page.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_utils.dart';

void main() {
  testWidgets('home page shows a tile for every demo', (tester) async {
    await pumpApp(tester);

    expect(find.text('NEON LAB'), findsOneWidget);
    expect(find.text('${neonDemos.length} EFFECTS ONLINE'), findsOneWidget);

    for (final demo in neonDemos) {
      final title = find.text(demo.title.toUpperCase());
      await tester.scrollUntilVisible(title, 300, scrollable: homeScrollable);
      expect(title, findsOneWidget);
      expect(find.text(demo.subtitle), findsOneWidget);
    }

    // Let the entrance animations of tiles built while scrolling finish.
    await tester.pump(const Duration(seconds: 2));
  });

  for (final demo in neonDemos) {
    testWidgets('${demo.title}: opens from its tile and goes back', (
      tester,
    ) async {
      await pumpApp(tester);
      await openTile(tester, demo.title);
      final title = find.text(demo.title.toUpperCase());

      // The title has flown into the demo's app bar; the home page is hidden.
      expect(find.text('NEON LAB'), findsNothing);
      expect(title, findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.tap(find.byTooltip('Back'));
      await settleTransition(tester);

      // Back on the (scrolled) home page, with the tile where we left it.
      expect(find.byType(AnimationGalleryPage), findsOneWidget);
      expect(find.byTooltip('Back'), findsNothing);
      expect(title, findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
