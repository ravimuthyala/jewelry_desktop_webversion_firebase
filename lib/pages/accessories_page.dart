import 'package:flutter/material.dart';
import 'package:jewelry_desktop/pages/widgets/site_chrome.dart';
// if you use it elsewhere (optional)
import 'widgets/product_card.dart';
import 'package:jewelry_desktop/models/product_detail.dart';
import 'package:jewelry_desktop/data/catalog.dart'; // ✅ contains demoProductDetails()
// if ProductCard uses it internally (optional)
// ✅ only if these types are here


class AccessoriesPage extends StatelessWidget {
  const AccessoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    // ✅ Single source of truth: ProductDetail list
    final all = demoProductDetails();

    // ✅ Filter accessories (adjust keywords if your category names differ)
    final accessories = all.where((p) {
      final c = p.category.toLowerCase();
      return c.contains("accessor") ||
          c.contains("maang") ||
          c.contains("tikka") ||
          c.contains("hair") ||
          c.contains("brooch") ||
          c.contains("nose") ||
          c.contains("anklet"); // optional
    }).toList();

    return Scaffold(
      backgroundColor: cs.surface,
      body: Column(
        children: [
          const SiteHeader(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const _Header(
                          title: "Accessories",
                          subtitle:
                              "Maang tikka, hair accessories, anklets & more — complete the look.",
                          asset: "images/accessories.png",
                        ),
                        const SizedBox(height: 16),
                        _ProductGrid(details: accessories),
                      ],
                    ),
                  ),
                  const SiteFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String title, subtitle, asset;
  const _Header({
    required this.title,
    required this.subtitle,
    required this.asset,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: cs.surfaceContainerHighest,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: theme.textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                Text(subtitle,
                    style: theme.textTheme.bodyLarge
                        ?.copyWith(color: cs.onSurfaceVariant)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: SizedBox(
              width: 420,
              height: 160,
              child: Image.asset(
                asset,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Center(child: Icon(Icons.image_outlined, size: 54)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductGrid extends StatelessWidget {
  final List<ProductDetail> details;
  const _ProductGrid({required this.details});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final cols = c.maxWidth >= 1100 ? 4 : (c.maxWidth >= 780 ? 3 : 2);

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: details.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: cols,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.84,
          ),
          itemBuilder: (context, i) => ProductCard(
            detail: details[i], // ✅ this is what enables navigation to PDP
            tall: true,
          ),
        );
      },
    );
  }
}
