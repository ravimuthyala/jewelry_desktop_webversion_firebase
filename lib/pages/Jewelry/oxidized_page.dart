import 'package:flutter/material.dart';
import 'package:jewelry_desktop/data/catalog.dart'; // ✅ demoProductDetails()
import 'jewelry_category_base_page.dart';

class OxidizedPage extends StatelessWidget {
  const OxidizedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final all = demoProductDetails();

    final oxidized = all.where((p) {
      final cat = p.category.toLowerCase();
      final title = p.title.toLowerCase();
      final finishes = p.finishes.map((e) => e.toLowerCase()).join(' ');
      return cat.contains('oxidized') || title.contains('oxidized') || finishes.contains('oxidized');
    }).toList();

    return JewelryCategoryBasePage(
      title: "Oxidized",
      subtitle: "Indo-western staples — bold, boho, and everyday friendly.",
      heroAsset: "assets/images/oxidized.jpg",
      products: oxidized,
    );
  }
}
