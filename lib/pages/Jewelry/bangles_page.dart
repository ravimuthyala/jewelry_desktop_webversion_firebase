import 'package:flutter/material.dart';
import 'jewelry_category_base_page.dart';
import '../../web_app.dart';

class BanglesPage extends StatelessWidget {
  const BanglesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return JewelryCategoryBasePage(
      title: "Bangles",
      subtitle: "Gold finish sets, kadas & stacks — festive-ready in minutes.",
      heroAsset: "assets/images/bangles.jpg",
      products: demoProducts(),
    );
  }
}
