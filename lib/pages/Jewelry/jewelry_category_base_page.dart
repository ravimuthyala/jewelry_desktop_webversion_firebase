import 'package:flutter/material.dart';
import '../widgets/product_card.dart';
import 'package:jewelry_desktop/models/product_detail.dart';
import 'package:jewelry_desktop/pages/widgets/site_chrome.dart';
import 'package:jewelry_desktop/pages/widgets/category_helpers.dart';

class JewelryCategoryBasePage extends StatelessWidget {
  final String title;
  final String subtitle;
  final String heroAsset;

  // ✅ switched to ProductDetail so PDP navigation works everywhere
  final List<ProductDetail> products;

  const JewelryCategoryBasePage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.heroAsset,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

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
                        BreadcrumbRow(
                          items: const ["Home", "Jewelry"],
                          last: title,
                          onHomeTap: () => Navigator.of(context).popUntil((r) => r.isFirst),
                        ),
                        const SizedBox(height: 10),

                        Container(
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
                                    Text(
                                      title,
                                      style: theme.textTheme.headlineSmall?.copyWith(
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: -0.5,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      subtitle,
                                      style: theme.textTheme.bodyLarge?.copyWith(
                                        color: cs.onSurfaceVariant,
                                        height: 1.3,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Wrap(
                                      spacing: 10,
                                      runSpacing: 10,
                                      children: const [
                                        InfoPill(icon: Icons.local_shipping_outlined, label: "Ships fast"),
                                        InfoPill(icon: Icons.cached_rounded, label: "Easy returns"),
                                        InfoPill(icon: Icons.verified_outlined, label: "Quality promise"),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(22),
                                child: Container(
                                  width: 420,
                                  height: 140,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
                                  ),
                                  child: Image.asset(
                                    heroAsset,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => const Center(
                                      child: Icon(Icons.image_outlined, size: 54),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),

                        LayoutBuilder(
                          builder: (context, c) {
                            final showSidebar = c.maxWidth >= 980;

                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (showSidebar) ...[
                                  const SizedBox(width: 320, child: FilterSidebar()),
                                  const SizedBox(width: 16),
                                ],
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Wrap(
                                              spacing: 10,
                                              runSpacing: 10,
                                              children: const [
                                                QuickChip("Under ₹499"),
                                                QuickChip("New"),
                                                QuickChip("Trending"),
                                                QuickChip("Lightweight"),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          const SortDropdown(),
                                        ],
                                      ),
                                      const SizedBox(height: 12),

                                      Text(
                                        "${products.length} items",
                                        style: theme.textTheme.labelLarge?.copyWith(
                                          fontWeight: FontWeight.w800,
                                          color: cs.onSurfaceVariant,
                                        ),
                                      ),
                                      const SizedBox(height: 12),

                                      LayoutBuilder(
                                        builder: (context, gc) {
                                          final cols = gc.maxWidth >= 1100 ? 3 : (gc.maxWidth >= 900 ? 3 : 2);
                                          return GridView.builder(
                                            shrinkWrap: true,
                                            physics: const NeverScrollableScrollPhysics(),
                                            itemCount: products.length,
                                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: cols,
                                              crossAxisSpacing: 22,
                                              mainAxisSpacing: 22,
                                              mainAxisExtent: 540,
                                            ),

                                            // ✅ Card click + Add to Bag -> PDP (handled inside ProductCard(detail: ...))
                                            itemBuilder: (context, i) => ProductCard(
                                              detail: products[i],
                                              tall: true,
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),

                  // ✅ full width footer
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