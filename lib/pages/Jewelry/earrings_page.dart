import 'package:flutter/material.dart';
import 'jewelry_category_base_page.dart';
import '../../web_app.dart';

class EarringsPage extends StatelessWidget {
  const EarringsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return JewelryCategoryBasePage(
      title: "Earrings",
      subtitle: "Jhumkas, studs, chandbalis & statement drops — lightweight and photo-ready.",
      heroAsset: "assets/images/earrings.jpg",
      products: demoProducts(),
    );
  }
}
