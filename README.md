# Neon Lab

[![CI](https://github.com/HammasT1/Flutter_Neon/actions/workflows/ci.yml/badge.svg)](https://github.com/HammasT1/Flutter_Neon/actions/workflows/ci.yml)

A Flutter playground of glowing neon animations. Nine effects, each drawn with
`CustomPainter` or composed from widgets, share one dark cyberpunk theme, a
gallery with live previews, and title transitions between pages. Every
effect has a **View code** button that shows its real source, highlighted,
with one-tap copy.

<p align="center">
  <img src="screenshots/gallery.gif" width="260" alt="Scrolling through the Neon Lab gallery: glowing tiles, each playing a small live preview of its effect">
  &nbsp;&nbsp;
  <img src="screenshots/navigation.gif" width="260" alt="Opening the Bio Scanner and Pulse Buttons demos from the gallery; the tile title flies into the page header">
</p>

## Effects

| Effect | What it does | Built with |
| --- | --- | --- |
| Pulse Buttons | Buttons whose glow breathes on a 2 second loop | `AnimationController`, `BoxShadow` |
| Glass Card | A frosted card you drag to tilt in 3D and flick to spin | `Matrix4` perspective, `glass_kit` |
| Swipe Cards | A card deck that reacts to swipes in four directions | `GestureDetector`, elastic curves |
| Bio Scanner | A laser line sweeping over a glass card | `flutter_animate` |
| Liquid Energy | Three blurred arcs orbiting at different radii | `CustomPainter`, `MaskFilter` |
| Particle Field | A field of drifting, glowing sparks | `CustomPainter` |
| Waves | Three sine waves moving in sync | `CustomPainter` paths |
| Neon Rings | Rings expanding out of a pulsing core | `CustomPainter` |
| Void Drift | A starfield where near stars fall faster and brighter | `CustomPainter` driven by a repaint listenable |

## Getting started

You need Flutter 3.47.5 (stable channel). To run on Android you also need
JDK 17 and the Android SDK; `flutter doctor` tells you what's missing.

```bash
git clone https://github.com/HammasT1/Flutter_Neon.git
cd Flutter_Neon
flutter pub get
flutter run
```

The fonts ship with the app, so it looks the same offline.

## Tests

```bash
flutter test
```

- **Navigation:** opens every effect from its gallery tile and comes back.
- **Catalog:** every tile has its own route, and every route has a tile.
- **Screenshots (golden tests):** compare the gallery and seven effects
  against the images in [test/goldens/](test/goldens/).
- **Performance:** animated screens must repaint without rebuilding widgets.
  The test counts rebuilds over one second of animation, and the budget is
  zero for every painter-driven screen.

After an intended UI change, the screenshot tests fail until you refresh
the images:

```bash
flutter test --update-goldens
```

Look at the changed PNGs before committing them. They are the record of what
the app should look like.

CI runs formatting, `flutter analyze` and all tests on every push and pull
request, then builds a debug APK you can download from the run's page. If a
screenshot test fails there, the run uploads the expected, actual and diff
images as `golden-failures`.

## Project structure

```
lib/
├── main.dart                     # App entry, routes, font setup
├── core/
│   ├── code/                     # Dart syntax highlighter for the View code sheet
│   ├── theme/                    # Colors, text styles, app theme, page transition
│   └── widgets/                  # NeonScaffold, animated background, glass panels, hero title
└── features/neon_animations/presentation/
    ├── demo_catalog.dart         # The list of effects shown in the gallery
    ├── pages/                    # Gallery and one screen per effect
    └── widgets/                  # DemoScaffold, code sheet, cards, buttons, live previews
```

## Adding an effect

1. Create a screen in `pages/` and wrap it in `DemoScaffold(route:
   '/your-route', ...)`. That gives it the title, accent color, the title
   flight from the gallery and the View code button.
2. Add a `NeonDemo` entry to `demo_catalog.dart` with a title, subtitle, icon,
   route, accent color and `sources`: the files the View code sheet shows,
   with the effect itself first. Files in `pages/` and `widgets/` are bundled
   automatically.
3. Register the route in `appRoutes` in `main.dart`.
4. Add a case for the route in `DemoPreview` to give the tile a live preview.

The catalog tests fail if a tile and a route don't match, the code sheet
tests fail if a source file isn't bundled, and the navigation test picks up
the new tile automatically.

## Fonts

[Orbitron](https://github.com/theleagueof/orbitron),
[Exo 2](https://github.com/googlefonts/Exo-2.0) and
[JetBrains Mono](https://github.com/JetBrains/JetBrainsMono) are bundled in
`assets/google_fonts/` under the SIL Open Font License 1.1. Their licenses
appear on the app's license page.
