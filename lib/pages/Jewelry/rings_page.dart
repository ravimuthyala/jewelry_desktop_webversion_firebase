import 'package:flutter/material.dart';
import 'jewelry_category_base_page.dart';
import '../../web_app.dart';

class RingsPage extends StatelessWidget {
  const RingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return JewelryCategoryBasePage(
      title: "Rings",
      subtitle: "Adjustable rings with premium finish — minimal to statement.",
      heroAsset: "assets/images/rings.jpg",
      products: demoNewArrivals(),
    );
  }
}
