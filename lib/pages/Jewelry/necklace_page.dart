import 'package:flutter/material.dart';
import 'package:jewelry_desktop/data/catalog.dart'; // ✅ demoProductDetails()
import 'jewelry_category_base_page.dart';

class NecklacePage extends StatelessWidget {
  const NecklacePage({super.key});

  @override
  Widget build(BuildContext context) {
    final all = demoProductDetails();
    final necklaces = all.where((p) {
      final c = p.category.toLowerCase();
      return c.contains('necklace'); // matches "Necklace" and "Necklace Set"
    }).toList();

    return JewelryCategoryBasePage(
      title: "Necklace",
      subtitle: "Chokers, long harams & minimal pendants — match it with any look.",
      heroAsset: "images/necklace_3.png",
      products: necklaces,
    );
  }
}
