import 'package:flutter/material.dart';

import '../theme/neon_styles.dart';
import 'neon_background.dart';

/// Page shell used by every screen: animated background, glowing app bar and
/// a back button. Leave [title] null for a page without an app bar.
class NeonScaffold extends StatelessWidget {
  const NeonScaffold({
    super.key,
    this.title,
    required this.body,
    this.accent = NeonColors.cyan,
    this.actions,
  });

  final String? title;
  final Widget body;
  final Color accent;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NeonColors.background,
      extendBodyBehindAppBar: true,
      appBar: title == null
          ? null
          : _NeonAppBar(title: title!, accent: accent, actions: actions),
      body: Stack(
        fit: StackFit.expand,
        children: [
          NeonBackground(accent: accent),
          SafeArea(child: body),
        ],
      ),
    );
  }
}

class _NeonAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _NeonAppBar({required this.title, required this.accent, this.actions});

  final String title;
  final Color accent;
  final List<Widget>? actions;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 1);

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.of(context).canPop();

    return AppBar(
      automaticallyImplyLeading: false,
      leading: canPop
          ? Padding(
              padding: const EdgeInsets.only(left: 8),
              // Center keeps the button round; the leading slot is taller
              // than it is wide and would otherwise stretch it into an oval.
              child: Center(
                child: IconButton(
                  tooltip: 'Back',
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: Icon(Icons.arrow_back_ios_new, size: 16, color: accent),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.05),
                    side: BorderSide(color: accent.withValues(alpha: 0.4)),
                  ),
                ),
              ),
            )
          : null,
      title: Text(
        title.toUpperCase(),
        style: NeonStyles.display(
          size: 16,
          spacing: 4,
        ).copyWith(shadows: NeonStyles.textGlow(accent)),
      ),
      actions: actions,
      flexibleSpace: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              NeonColors.background.withValues(alpha: 0.9),
              NeonColors.background.withValues(alpha: 0),
            ],
          ),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.transparent, accent, Colors.transparent],
            ),
            boxShadow: [
              BoxShadow(color: accent.withValues(alpha: 0.6), blurRadius: 8),
            ],
          ),
        ),
      ),
    );
  }
}
