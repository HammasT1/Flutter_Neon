import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/theme/neon_styles.dart';
import '../../../../core/widgets/glass_panel.dart';
import '../../../../core/widgets/neon_hero_title.dart';
import '../../../../core/widgets/neon_scaffold.dart';
import '../demo_catalog.dart';
import '../widgets/demo_preview.dart';

class AnimationGalleryPage extends StatelessWidget {
  const AnimationGalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return NeonScaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final columns = width >= 1000
              ? 4
              : width >= 640
              ? 3
              : 2;

          return CustomScrollView(
            slivers: [
              const SliverPadding(
                padding: EdgeInsets.fromLTRB(20, 32, 20, 28),
                sliver: SliverToBoxAdapter(child: _Header()),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverGrid.builder(
                  itemCount: neonDemos.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.7,
                  ),
                  itemBuilder: (context, i) => _DemoTile(demo: neonDemos[i])
                      .animate(delay: (80 * i).ms)
                      .fadeIn(duration: 450.ms)
                      .slideY(begin: 0.15, curve: Curves.easeOutCubic),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 32),
                sliver: SliverToBoxAdapter(
                  child: Text(
                    'Tap a card to open it. Some demos react to touch and drag.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: NeonColors.textMuted,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => const LinearGradient(
            colors: [NeonColors.cyan, NeonColors.purple, NeonColors.pink],
          ).createShader(bounds),
          child: Text(
            'NEON LAB',
            textAlign: TextAlign.center,
            style: NeonStyles.display(
              size: 40,
              weight: FontWeight.w900,
              spacing: 8,
            ).copyWith(shadows: NeonStyles.textGlow(Colors.white)),
          ),
        ).animate().fadeIn(duration: 600.ms).scaleXY(begin: 0.9),
        const SizedBox(height: 12),
        Text(
          'Animation playground',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: NeonColors.textMuted,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 16),
        GlassPanel(
          accent: NeonColors.green,
          radius: 30,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: NeonColors.green,
                      shape: BoxShape.circle,
                      boxShadow: NeonStyles.neonGlow(NeonColors.green),
                    ),
                  )
                  .animate(onPlay: (c) => c.repeat(reverse: true))
                  .fade(begin: 1, end: 0.3, duration: 900.ms),
              const SizedBox(width: 8),
              Text(
                '${neonDemos.length} EFFECTS ONLINE',
                style: NeonStyles.display(
                  size: 10,
                  color: NeonColors.green,
                  spacing: 2,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DemoTile extends StatefulWidget {
  const _DemoTile({required this.demo});

  final NeonDemo demo;

  @override
  State<_DemoTile> createState() => _DemoTileState();
}

class _DemoTileState extends State<_DemoTile> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final demo = widget.demo;
    final active = _hovered || _pressed;

    return Semantics(
      button: true,
      label: demo.title,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTapDown: (_) => setState(() => _pressed = true),
          onTapUp: (_) => setState(() => _pressed = false),
          onTapCancel: () => setState(() => _pressed = false),
          onTap: () => Navigator.pushNamed(context, demo.route),
          child: AnimatedScale(
            scale: _pressed ? 0.97 : 1,
            duration: const Duration(milliseconds: 120),
            child: GlassPanel(
              accent: demo.color,
              glow: active ? 1 : 0.3,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: demo.color.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            DemoPreview(route: demo.route, color: demo.color),
                            Positioned(
                              top: 6,
                              right: 6,
                              child: Icon(
                                demo.icon,
                                size: 14,
                                color: demo.color.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  NeonHeroTitle(
                    tag: demo.route,
                    text: demo.title.toUpperCase(),
                    style: NeonStyles.display(size: 12, spacing: 1),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    demo.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: NeonColors.textMuted,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        'OPEN',
                        style: NeonStyles.display(
                          size: 9,
                          color: demo.color,
                          spacing: 2,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(Icons.arrow_forward, size: 12, color: demo.color),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
