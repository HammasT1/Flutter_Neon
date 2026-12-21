import 'package:flutter/material.dart';
import 'package:flutter_neon/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

/// Starts the app on a phone-sized screen (360x780 logical pixels) with its
/// fonts loaded and the home page's entrance animations finished.
Future<void> pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(const ProviderScope(child: MyApp()));
  await loadFonts(tester);
  // flutter_animate starts its entrance animations from timers, and they only
  // begin moving on the frame after that, so pump twice.
  await tester.pump(const Duration(seconds: 1));
  await tester.pump(const Duration(seconds: 2));
}

/// Waits for any fonts requested so far, then repaints with them.
///
/// Font files load with real I/O, which the test's fake clock can't advance,
/// hence runAsync.
Future<void> loadFonts(WidgetTester tester) async {
  await tester.runAsync(() => GoogleFonts.pendingFonts());
  await tester.pump();
}

/// Lets route transitions finish. The demos loop forever, so pumpAndSettle
/// would never return.
Future<void> settleTransition(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
}

/// Pushes [route] on top of the home page, as tapping its tile would.
Future<void> openRoute(WidgetTester tester, String route) async {
  tester.state<NavigatorState>(find.byType(Navigator)).pushNamed(route);
  await settleTransition(tester);
  await loadFonts(tester);
}

Finder get homeScrollable => find.byType(Scrollable).first;

/// Scrolls the home page until [demoTitle]'s tile is on screen (only if it
/// isn't already), waits for scrolling to stop, then taps it to open the demo.
Future<void> openTile(WidgetTester tester, String demoTitle) async {
  final title = find.text(demoTitle.toUpperCase());
  if (title.hitTestable().evaluate().isEmpty) {
    await tester.scrollUntilVisible(title, 300, scrollable: homeScrollable);
  }
  // A tap during a scroll fling only stops the fling, so let it come to rest.
  await tester.pump(const Duration(seconds: 2));

  await tester.tap(title);
  await settleTransition(tester);
  await loadFonts(tester);

  expect(
    tester.state<NavigatorState>(find.byType(Navigator)).canPop(),
    isTrue,
    reason: 'tapping the $demoTitle tile should open its page',
  );
}
