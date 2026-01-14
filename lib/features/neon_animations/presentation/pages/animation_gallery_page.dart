import 'package:flutter/material.dart';

class AnimationGalleryPage extends StatelessWidget {
  const AnimationGalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("NEON LAB"), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                children: [
                  _card(context, "Buttons", Icons.ads_click, "/buttons"),
                  _card(context, "Glass Card", Icons.credit_card, "/cards"),
                  _card(
                    context,
                    "Swipeable Cards",
                    Icons.touch_app,
                    "/swipeable",
                  ),
                  _card(context, "Scan Effect", Icons.qr_code_2, "/scan"),
                  _card(context, "Liquid Energy", Icons.water_drop, "/energy"),
                  _card(context, "Particles", Icons.blur_on, "/particles"),
                  _card(context, "Waves", Icons.waves, "/waves"),
                  _card(context, "Rings", Icons.circle, "/rings"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card(
    BuildContext context,
    String title,
    IconData icon,
    String route,
  ) {
    return InkWell(
      onTap: route.isNotEmpty
          ? () => Navigator.pushNamed(context, route)
          : null,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: Colors.cyanAccent.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.cyanAccent),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(letterSpacing: 1),
            ),
          ],
        ),
      ),
    );
  }
}
