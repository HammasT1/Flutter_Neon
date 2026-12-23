import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/code/dart_highlighter.dart';
import '../../../../core/theme/neon_styles.dart';
import '../demo_catalog.dart';

/// Where the demos' source files are bundled. pubspec.yaml lists the pages/
/// and widgets/ folders as assets, so the sheet shows the code that is
/// actually running.
const demoSourceRoot = 'lib/features/neon_animations/presentation/';

/// Opens a sheet showing [demo]'s source with a copy button.
Future<void> showCodeSheet(
  BuildContext context,
  NeonDemo demo, {
  Color? accent,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black54,
    builder: (_) => CodeSheet(demo: demo, accent: accent ?? demo.color),
  );
}

class CodeSheet extends StatefulWidget {
  const CodeSheet({super.key, required this.demo, required this.accent});

  final NeonDemo demo;
  final Color accent;

  @override
  State<CodeSheet> createState() => _CodeSheetState();
}

class _CodeSheetState extends State<CodeSheet> {
  late final Future<List<String>> _sources = Future.wait([
    for (final file in widget.demo.sources)
      rootBundle.loadString('$demoSourceRoot$file'),
  ]);

  int _selected = 0;
  bool _copied = false;
  Timer? _copiedTimer;

  @override
  void dispose() {
    _copiedTimer?.cancel();
    super.dispose();
  }

  Future<void> _copy(String source) async {
    await Clipboard.setData(ClipboardData(text: source));
    if (!mounted) return;
    setState(() => _copied = true);
    _copiedTimer?.cancel();
    _copiedTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  void _select(int index) => setState(() {
    _selected = index;
    _copied = false;
  });

  @override
  Widget build(BuildContext context) {
    final accent = widget.accent;
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.4,
      maxChildSize: 1,
      expand: false,
      builder: (context, scrollController) => DecoratedBox(
        decoration: BoxDecoration(
          color: NeonColors.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: Border(
            top: BorderSide(color: accent.withValues(alpha: 0.6), width: 1.2),
          ),
          boxShadow: NeonStyles.neonGlow(accent, intensity: 0.5),
        ),
        child: FutureBuilder<List<String>>(
          future: _sources,
          builder: (context, snapshot) {
            final sources = snapshot.data;
            final source = sources?[_selected].trimRight();
            return Column(
              children: [
                _handle(accent),
                _header(accent, source),
                if (widget.demo.sources.length > 1) _fileTabs(accent),
                _note(),
                Divider(height: 1, color: accent.withValues(alpha: 0.2)),
                Expanded(
                  child: switch (snapshot) {
                    _ when snapshot.hasError => const _Message(
                      "Couldn't load the source.",
                    ),
                    _ when source == null => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    _ => _CodeView(
                      source: source,
                      controller: scrollController,
                    ),
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _handle(Color accent) => Container(
    margin: const EdgeInsets.only(top: 10, bottom: 4),
    width: 40,
    height: 4,
    decoration: BoxDecoration(
      color: accent.withValues(alpha: 0.5),
      borderRadius: BorderRadius.circular(2),
    ),
  );

  Widget _header(Color accent, String? source) {
    final fileName = widget.demo.sources[_selected].split('/').last;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 12, 8),
      child: Row(
        children: [
          Icon(Icons.code, color: accent, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('SOURCE', style: NeonStyles.display(size: 13)),
                const SizedBox(height: 2),
                Text(
                  fileName,
                  overflow: TextOverflow.ellipsis,
                  style: _monoStyle(color: NeonColors.textMuted),
                ),
              ],
            ),
          ),
          OutlinedButton.icon(
            onPressed: source == null ? null : () => _copy(source),
            icon: Icon(_copied ? Icons.check : Icons.copy, size: 16),
            label: Text(
              _copied ? 'COPIED' : 'COPY',
              style: NeonStyles.display(size: 11, color: accent, spacing: 2),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: accent,
              side: BorderSide(color: accent.withValues(alpha: 0.6)),
              shape: const StadiumBorder(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _fileTabs(Color accent) {
    final files = widget.demo.sources;
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: files.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final selected = i == _selected;
          return Center(
            child: ChoiceChip(
              label: Text(files[i].split('/').last),
              selected: selected,
              showCheckmark: false,
              onSelected: (_) => _select(i),
              labelStyle: _monoStyle(
                color: selected ? accent : NeonColors.textMuted,
              ),
              backgroundColor: Colors.transparent,
              selectedColor: accent.withValues(alpha: 0.15),
              side: BorderSide(
                color: accent.withValues(alpha: selected ? 0.7 : 0.25),
              ),
              shape: const StadiumBorder(),
            ),
          );
        },
      ),
    );
  }

  Widget _note() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 4, 20, 10),
    child: Text(
      'Uses NeonColors, NeonStyles and NeonScaffold from lib/core. '
      'Copy those too, or swap in your own colors and Scaffold.',
      style: Theme.of(
        context,
      ).textTheme.bodySmall?.copyWith(color: NeonColors.textMuted, height: 1.4),
    ),
  );
}

TextStyle _monoStyle({Color color = NeonColors.textPrimary}) =>
    GoogleFonts.jetBrainsMono(fontSize: 12, height: 1.6, color: color);

const _codeColors = (
  keyword: NeonColors.pink,
  type: NeonColors.cyan,
  string: NeonColors.lime,
  number: NeonColors.orange,
  comment: NeonColors.textMuted,
  annotation: NeonColors.yellow,
);

/// Line numbers beside highlighted, selectable code. Long lines scroll
/// sideways rather than wrapping, so the code keeps its shape.
class _CodeView extends StatelessWidget {
  const _CodeView({required this.source, required this.controller});

  final String source;
  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    final base = _monoStyle();
    final lineCount = '\n'.allMatches(source).length + 1;
    final theme = CodeTheme(
      base: base,
      keyword: _codeColors.keyword,
      type: _codeColors.type,
      string: _codeColors.string,
      number: _codeColors.number,
      comment: _codeColors.comment,
      annotation: _codeColors.annotation,
    );

    return ColoredBox(
      color: const Color(0xFF07080F),
      child: SingleChildScrollView(
        controller: controller,
        padding: const EdgeInsets.fromLTRB(12, 16, 16, 32),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExcludeSemantics(
              child: Text(
                [for (var i = 1; i <= lineCount; i++) '$i'].join('\n'),
                textAlign: TextAlign.right,
                style: base.copyWith(
                  color: NeonColors.textMuted.withValues(alpha: 0.5),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SelectableText.rich(highlightDart(source, theme)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Center(
    child: Text(text, style: const TextStyle(color: NeonColors.textMuted)),
  );
}
