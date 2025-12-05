import 'package:flutter/material.dart';
import 'jewelry_category_base_page.dart';
import '../../web_app.dart';

class KundanPage extends StatelessWidget {
  const KundanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return JewelryCategoryBasePage(
      title: "Kundan",
      subtitle: "Wedding-ready kundan sets with pearls & stones — luxe look, easy wear.",
      heroAsset: "assets/images/kundan.jpg",
      products: demoNewArrivals(),
    );
  }
}
