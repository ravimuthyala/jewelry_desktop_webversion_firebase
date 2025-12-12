import 'package:flutter/material.dart';
// ✅ Product, ProductCard, demo lists
import 'package:jewelry_desktop/pages/widgets/site_chrome.dart';
import 'package:jewelry_desktop/pages/widgets/category_helpers.dart';

class CategoryPage extends StatelessWidget {
  final String title;
  const CategoryPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final products = demoCategoryProducts(title);

    return Scaffold(
      backgroundColor: cs.surface,
      body: Column(
        children: [
          const SiteHeader(), // ✅ changed
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BreadcrumbRow(
                      items: const ["Home", "Jewelry"],
                      last: title,
                      onHomeTap: () => Navigator.of(context).popUntil((r) => r.isFirst),
                    ),

                    const SizedBox(height: 10),

                    // ... your UI unchanged ...

                    const SizedBox(height: 20),
                    // ❌ remove DesktopFooter from here
                  ],
                ),
              ),
            ),
          ),
          const SiteFooter(), // ✅ full-width footer
        ],
      ),
    );
  }
}
