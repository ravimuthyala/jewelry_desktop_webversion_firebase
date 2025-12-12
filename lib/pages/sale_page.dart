import 'package:flutter/material.dart';
import 'package:jewelry_desktop/data/catalog.dart';
import 'package:jewelry_desktop/pages/widgets/product_card.dart';
import 'package:jewelry_desktop/pages/widgets/site_chrome.dart';

class SalePage extends StatelessWidget {
  const SalePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final products = demoSaleProducts(); // List<ProductDetail>

    return Scaffold(
      backgroundColor: cs.surface,
      body: Column(
        children: [
          const SiteHeader(),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ... your header UI unchanged ...

                    const SizedBox(height: 16),

                    LayoutBuilder(builder: (context, c) {
                      final cols = c.maxWidth >= 1100 ? 4 : (c.maxWidth >= 780 ? 3 : 2);
                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: products.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: cols,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          childAspectRatio: 0.84,
                        ),
                        itemBuilder: (context, i) =>
                            ProductCard(detail: products[i], tall: true),
                      );
                    }),

                    const SizedBox(height: 20),
                    const SiteFooter(),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
