import 'package:flutter/material.dart';
import 'package:jewelry_desktop/data/catalog.dart'; // ✅ demoProductDetails()
// ✅ ProductDetail model
import 'jewelry_category_base_page.dart';

class BanglesPage extends StatelessWidget {
  const BanglesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final all = demoProductDetails();
    final bangles = all
        .where((p) => p.category.toLowerCase().contains("bangles"))
        .toList();

    return JewelryCategoryBasePage(
      title: "Bangles",
      subtitle: "Gold finish sets, kadas & stacks — festive-ready in minutes.",
      heroAsset: "images/bangles.jpg",
      products: bangles,
    );
  }
}
