import 'package:flutter/material.dart';

import '../../../../core/widgets/neon_icon_button.dart';
import '../../../../core/widgets/neon_scaffold.dart';
import '../demo_catalog.dart';
import 'code_sheet.dart';

/// Page shell for a demo: takes the title, accent and hero tag from the
/// demo catalog and adds a "View code" button to the app bar.
class DemoScaffold extends StatelessWidget {
  const DemoScaffold({
    super.key,
    required this.route,
    required this.body,
    this.accent,
  });

  /// The demo's route in the catalog, e.g. '/rings'.
  final String route;
  final Widget body;

  /// Overrides the catalog color, for demos whose accent changes.
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    final demo = demoFor(route);
    final color = accent ?? demo.color;
    return NeonScaffold(
      title: demo.title,
      heroTag: route,
      accent: color,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: NeonIconButton(
            icon: Icons.code,
            tooltip: 'View code',
            accent: color,
            onPressed: () => showCodeSheet(context, demo, accent: color),
          ),
        ),
      ],
      body: body,
    );
  }
}
