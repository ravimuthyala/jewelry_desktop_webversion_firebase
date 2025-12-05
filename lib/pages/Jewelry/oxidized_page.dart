import 'package:flutter/material.dart';
import 'jewelry_category_base_page.dart';
import '../../web_app.dart';

class OxidizedPage extends StatelessWidget {
  const OxidizedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return JewelryCategoryBasePage(
      title: "Oxidized",
      subtitle: "Indo-western staples — bold, boho, and everyday friendly.",
      heroAsset: "assets/images/oxidized.jpg",
      products: demoProducts(),
    );
  }
}
