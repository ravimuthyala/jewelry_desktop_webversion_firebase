import 'package:flutter/material.dart';
import '../widgets/product_card.dart';

import 'package:jewelry_desktop/data/catalog.dart'; // ✅ demoProductDetails()
import '../widgets/site_chrome.dart'; // ✅ SiteHeader/SiteFooter

class AnkletsPage extends StatelessWidget {
  const AnkletsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    // ✅ Use ProductDetail list so ProductCard(detail: ...) navigates to PDP
    final all = demoProductDetails();

    // ✅ Filter only anklets (adjust keyword if your category values differ)
    final anklets = all.where((p) => p.category.toLowerCase().contains("anklet")).toList();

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
                        _BreadcrumbRow(
                          items: const ["Home", "Jewelry", "Anklets"],
                          onTap: (i) => Navigator.of(context).popUntil((r) => r.isFirst),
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
                                      "Anklets",
                                      style: theme.textTheme.headlineSmall?.copyWith(
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: -0.5,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      "Everyday chains, ghungroo styles & festive pair sets — lightweight and photo-ready.",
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
                                        _InfoPill(icon: Icons.verified_outlined, label: "Skin-friendly"),
                                        _InfoPill(icon: Icons.local_shipping_outlined, label: "Ships fast"),
                                        _InfoPill(icon: Icons.currency_rupee, label: "Value picks"),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Container(
                                width: 420,
                                height: 140,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(22),
                                  color: Colors.white,
                                  border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
                                ),
                                child: const Center(child: Icon(Icons.image_outlined, size: 54)),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),

                        if (anklets.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            child: Text(
                              "No anklets found in catalog. Add items with category 'Anklets' to demoProductDetails().",
                              style: theme.textTheme.bodyLarge?.copyWith(color: cs.onSurfaceVariant),
                            ),
                          )
                        else
                          LayoutBuilder(
                            builder: (context, c) {
                              final cols = c.maxWidth >= 1100 ? 4 : (c.maxWidth >= 780 ? 3 : 2);

                              return GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: anklets.length,
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: cols,
                                  crossAxisSpacing: 14,
                                  mainAxisSpacing: 14,
                                  childAspectRatio: 0.84,
                                ),
                                // ✅ This ensures card click + Add to Bag navigates to PDP
                                itemBuilder: (context, i) => ProductCard(
                                  detail: anklets[i],
                                  tall: true,
                                ),
                              );
                            },
                          ),
                      ],
                    ),
                  ),

                  // ✅ footer outside padding for full-width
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

/// Small shared widgets (kept local so this file works alone)
class _BreadcrumbRow extends StatelessWidget {
  final List<String> items;
  final void Function(int index) onTap;
  const _BreadcrumbRow({required this.items, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Row(
      children: [
        for (int i = 0; i < items.length; i++) ...[
          InkWell(
            onTap: () => onTap(i),
            child: Text(
              items[i],
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: i == items.length - 1 ? cs.onSurface : cs.onSurfaceVariant,
              ),
            ),
          ),
          if (i != items.length - 1) ...[
            const SizedBox(width: 8),
            Icon(Icons.chevron_right, size: 18, color: cs.onSurfaceVariant),
            const SizedBox(width: 8),
          ]
        ]
      ],
    );
  }
}

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: Colors.white,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: cs.primary),
          const SizedBox(width: 8),
          Text(label, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}
