import 'package:flutter/services.dart';
import 'package:flutter_neon/features/neon_animations/presentation/demo_catalog.dart';
import 'package:flutter_neon/features/neon_animations/presentation/widgets/code_sheet.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_utils.dart';

void main() {
  group('bundled source', () {
    for (final demo in neonDemos) {
      test('${demo.title} source files are bundled', () async {
        expect(demo.sources, isNotEmpty);
        for (final file in demo.sources) {
          final source = await rootBundle.loadString('$demoSourceRoot$file');
          expect(source, contains('class '), reason: file);
        }
      });
    }
  });

  testWidgets('View code shows the source and copies it', (tester) async {
    String? clipboard;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          clipboard = (call.arguments as Map)['text'] as String;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );

    await pumpApp(tester);
    await openRoute(tester, '/buttons');

    await tester.tap(find.byTooltip('View code'));
    await tester.pump();
    // Source files load with real I/O, outside the test's fake clock.
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump(const Duration(milliseconds: 500));
    await loadFonts(tester);

    // The effect's own file comes first, then the screen around it.
    expect(find.text('neon_pulse_button.dart'), findsWidgets);
    expect(find.textContaining('class NeonPulseButton'), findsOneWidget);

    await tester.tap(find.text('COPY'));
    await tester.pump();
    expect(clipboard, startsWith('import '));
    expect(clipboard, contains('class NeonPulseButton'));
    expect(find.text('COPIED'), findsOneWidget);

    // Switching files shows the other one and resets the copy button.
    await tester.tap(find.text('neon_button_screen.dart'));
    await tester.pump();
    expect(find.textContaining('class NeonButtonScreen'), findsOneWidget);
    expect(find.text('COPY'), findsOneWidget);

    await tester.tap(find.text('COPY'));
    await tester.pump();
    expect(clipboard, contains('class NeonButtonScreen'));

    // The "Copied" label goes back after two seconds.
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('COPY'), findsOneWidget);
  });
}
