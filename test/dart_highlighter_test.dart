import 'package:flutter_neon/core/code/dart_highlighter.dart';
import 'package:flutter_test/flutter_test.dart';

/// The non-plain tokens, as (kind, text) pairs.
List<(DartToken, String)> marked(String source) =>
    tokenizeDart(source).where((t) => t.$1 != DartToken.plain).toList();

void main() {
  test('joining the tokens gives back the source exactly', () {
    const source = '''
@override
void paint(Canvas canvas, Size size) {
  // Draw the glow.
  final r = 12.5 * 0x10; /* inline */ print('it\\'s "fine"');
}
''';
    expect(tokenizeDart(source).map((t) => t.$2).join(), source);
  });

  test('picks out keywords, types, numbers and annotations', () {
    expect(marked('@override final Paint p = Paint()..strokeWidth = 2;'), [
      (DartToken.annotation, '@override'),
      (DartToken.keyword, 'final'),
      (DartToken.type, 'Paint'),
      (DartToken.type, 'Paint'),
      (DartToken.number, '2'),
    ]);
  });

  test('treats private class names as types', () {
    expect(marked('_StarPainter x;'), [(DartToken.type, '_StarPainter')]);
  });

  test('keeps words inside strings and comments out of keywords', () {
    expect(marked("'final class' // return void"), [
      (DartToken.string, "'final class'"),
      (DartToken.comment, '// return void'),
    ]);
  });

  test('handles escaped quotes, triple quotes and block comments', () {
    expect(marked(r"'it\'s'"), [(DartToken.string, r"'it\'s'")]);
    expect(marked("'''a\nb'''"), [(DartToken.string, "'''a\nb'''")]);
    expect(marked('/* a\n b */ x'), [(DartToken.comment, '/* a\n b */')]);
  });

  test('does not split numbers out of identifiers', () {
    expect(marked('w400 x2'), isEmpty);
  });
}
