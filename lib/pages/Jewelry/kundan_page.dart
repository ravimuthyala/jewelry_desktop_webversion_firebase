import 'package:flutter/material.dart';
import 'package:jewelry_desktop/data/catalog.dart'; // ✅ demoProductDetails()
import 'jewelry_category_base_page.dart';

class KundanPage extends StatelessWidget {
  const KundanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final all = demoProductDetails();
    final kundan = all
        .where((p) => p.category.toLowerCase().contains("kundan"))
        .toList();

    return JewelryCategoryBasePage(
      title: "Kundan",
      subtitle: "Wedding-ready kundan sets with pearls & stones — luxe look, easy wear.",
      heroAsset: "images/kundan.png", // keep consistent with your other pages/catalog
      products: kundan,
    );
  }
}
