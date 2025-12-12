import 'package:flutter/material.dart';
import 'package:jewelry_desktop/data/catalog.dart'; // ✅ demoProductDetails()
import 'jewelry_category_base_page.dart';

class EarringsPage extends StatelessWidget {
  const EarringsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final all = demoProductDetails();
    final earrings = all
        .where((p) => p.category.toLowerCase().contains("earring"))
        .toList();

    return JewelryCategoryBasePage(
      title: "Earrings",
      subtitle: "Jhumkas, studs, chandbalis & statement drops — lightweight and photo-ready.",
      heroAsset: "images/earrings.png", // use the same path style as your catalog
      products: earrings,
    );
  }
}
