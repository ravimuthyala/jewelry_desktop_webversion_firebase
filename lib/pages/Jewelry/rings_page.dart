import 'package:flutter/material.dart';
import 'package:jewelry_desktop/data/catalog.dart'; // ✅ demoProductDetails()
import 'jewelry_category_base_page.dart';

class RingsPage extends StatelessWidget {
  const RingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final all = demoProductDetails();

    final rings = all.where((p) => p.category.toLowerCase().contains('ring')).toList();

    return JewelryCategoryBasePage(
      title: "Rings",
      subtitle: "Adjustable rings with premium finish — minimal to statement.",
      heroAsset: "assets/images/rings.jpg",
      products: rings, // ✅ List<ProductDetail>
    );
  }
}
