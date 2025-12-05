import 'package:flutter/material.dart';
import 'jewelry_category_base_page.dart';
import '../../web_app.dart';

class NecklacePage extends StatelessWidget {
  const NecklacePage({super.key});

  @override
  Widget build(BuildContext context) {
    return JewelryCategoryBasePage(
      title: "Necklace",
      subtitle: "Chokers, long harams & minimal pendants — match it with any look.",
      heroAsset: "images/necklace_3.png",
      products: demoNewArrivals(),
    );
  }
}
