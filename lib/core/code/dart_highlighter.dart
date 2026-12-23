import 'package:flutter/painting.dart';

/// The kinds of token the highlighter tells apart.
enum DartToken { plain, keyword, type, string, number, comment, annotation }

/// Colors for each kind of token, applied over [base].
class CodeTheme {
  const CodeTheme({
    required this.base,
    required this.keyword,
    required this.type,
    required this.string,
    required this.number,
    required this.comment,
    required this.annotation,
  });

  final TextStyle base;
  final Color keyword;
  final Color type;
  final Color string;
  final Color number;
  final Color comment;
  final Color annotation;
}

const _comment = r'//[^\n]*|/\*[\s\S]*?\*/';
const _tripleSingle = r"r?'''[\s\S]*?'''";
const _tripleDouble = r'r?"""[\s\S]*?"""';
const _single = r"r?'(?:\\.|[^'\\\n])*'";
const _double = r'r?"(?:\\.|[^"\\\n])*"';
const _annotation = r'@[A-Za-z_]\w*';
const _number = r'\b(?:0x[0-9A-Fa-f]+|\d+(?:\.\d+)?(?:[eE][+-]?\d+)?)\b';
const _word = r'[A-Za-z_$][\w$]*';

// Order matters: comments and strings first, so words inside them aren't
// picked out as keywords.
final _token = RegExp(
  '(?<comment>$_comment)'
  '|(?<string>$_tripleSingle|$_tripleDouble|$_single|$_double)'
  '|(?<annotation>$_annotation)'
  '|(?<number>$_number)'
  '|(?<word>$_word)',
);

final _typeName = RegExp(r'^_?[A-Z]');

const _keywords = {
  'abstract', 'as', 'assert', 'async', 'await', 'base', 'break', 'case', //
  'catch', 'class', 'const', 'continue', 'covariant', 'default', 'deferred',
  'do', 'dynamic', 'else', 'enum', 'export', 'extends', 'extension',
  'external', 'factory', 'false', 'final', 'finally', 'for', 'get', 'if',
  'implements', 'import', 'in', 'interface', 'is', 'late', 'library', 'mixin',
  'new', 'null', 'on', 'operator', 'part', 'required', 'rethrow', 'return',
  'sealed', 'set', 'show', 'static', 'super', 'switch', 'sync', 'this',
  'throw', 'true', 'try', 'typedef', 'var', 'void', 'when', 'while', 'with',
  'yield',
};

/// Splits Dart source into tokens for display. It is a highlighter, not a
/// parser: string interpolation, for example, is colored as part of the
/// string. Joining the token texts gives back [source] exactly.
List<(DartToken, String)> tokenizeDart(String source) {
  final tokens = <(DartToken, String)>[];
  var plainStart = 0;

  void flushPlain(int end) {
    if (end > plainStart) {
      tokens.add((DartToken.plain, source.substring(plainStart, end)));
    }
  }

  for (final match in _token.allMatches(source)) {
    final kind = _kindOf(match);
    if (kind == DartToken.plain) continue; // Stays in the current plain run.
    flushPlain(match.start);
    tokens.add((kind, match[0]!));
    plainStart = match.end;
  }
  flushPlain(source.length);
  return tokens;
}

DartToken _kindOf(RegExpMatch match) {
  if (match.namedGroup('comment') != null) return DartToken.comment;
  if (match.namedGroup('string') != null) return DartToken.string;
  if (match.namedGroup('annotation') != null) return DartToken.annotation;
  if (match.namedGroup('number') != null) return DartToken.number;
  final word = match.namedGroup('word')!;
  if (_keywords.contains(word)) return DartToken.keyword;
  if (_typeName.hasMatch(word)) return DartToken.type;
  return DartToken.plain;
}

/// Dart source as a highlighted [TextSpan].
TextSpan highlightDart(String source, CodeTheme theme) {
  return TextSpan(
    style: theme.base,
    children: [
      for (final (kind, text) in tokenizeDart(source))
        TextSpan(text: text, style: _styleFor(kind, theme)),
    ],
  );
}

TextStyle? _styleFor(DartToken kind, CodeTheme theme) => switch (kind) {
  DartToken.plain => null,
  DartToken.keyword => TextStyle(color: theme.keyword),
  DartToken.type => TextStyle(color: theme.type),
  DartToken.string => TextStyle(color: theme.string),
  DartToken.number => TextStyle(color: theme.number),
  DartToken.annotation => TextStyle(color: theme.annotation),
  DartToken.comment => TextStyle(
    color: theme.comment,
    fontStyle: FontStyle.italic,
  ),
};
