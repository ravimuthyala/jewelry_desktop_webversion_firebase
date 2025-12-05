import 'package:flutter/material.dart';
import '../../web_app.dart'; // DesktopHeader/DesktopFooter, Product, ProductCard, demo lists

class JewelryCategoryBasePage extends StatelessWidget {
  final String title;
  final String subtitle;
  final String heroAsset; // example: assets/images/earrings.jpg
  final List<Product> products;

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
          const DesktopHeader(),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _BreadcrumbRow(
                      items: const ["Home", "Jewelry"],
                      last: title,
                      onHomeTap: () => Navigator.of(context).popUntil((r) => r.isFirst),
                    ),
                    const SizedBox(height: 10),

                    // Header / hero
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
                                    _InfoPill(icon: Icons.local_shipping_outlined, label: "Ships fast"),
                                    _InfoPill(icon: Icons.cached_rounded, label: "Easy returns"),
                                    _InfoPill(icon: Icons.verified_outlined, label: "Quality promise"),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),

                          // Hero image (asset)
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
                              const SizedBox(width: 320, child: _FilterSidebar()),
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
                                            _QuickChip("Under ₹499"),
                                            _QuickChip("New"),
                                            _QuickChip("Trending"),
                                            _QuickChip("Lightweight"),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      const _SortDropdown(),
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
                                          mainAxisExtent: 540,  // SAME as bestsellers big cards
                                        ),
                                        itemBuilder: (context, i) => ProductCard(
                                          product: products[i],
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

                    const SizedBox(height: 20),
                    const DesktopFooter(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ---------- UI Helpers ----------
class _BreadcrumbRow extends StatelessWidget {
  final List<String> items;
  final String last;
  final VoidCallback onHomeTap;

  const _BreadcrumbRow({
    required this.items,
    required this.last,
    required this.onHomeTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Row(
      children: [
        InkWell(
          onTap: onHomeTap,
          child: Text(
            items.first,
            style: theme.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: cs.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Icon(Icons.chevron_right, size: 18, color: cs.onSurfaceVariant),
        const SizedBox(width: 8),
        Text(
          items.last,
          style: theme.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w800,
            color: cs.onSurfaceVariant,
          ),
        ),
        const SizedBox(width: 8),
        Icon(Icons.chevron_right, size: 18, color: cs.onSurfaceVariant),
        const SizedBox(width: 8),
        Text(
          last,
          style: theme.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w900,
            color: cs.onSurface,
          ),
        ),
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

class _QuickChip extends StatelessWidget {
  final String label;
  const _QuickChip(this.label);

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
      child: Text(label, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800)),
    );
  }
}

class _SortDropdown extends StatelessWidget {
  const _SortDropdown();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: "Newest",
          items: const ["Newest", "Price: Low", "Price: High", "Top Rated"]
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (_) {},
        ),
      ),
    );
  }
}

class _FilterSidebar extends StatelessWidget {
  const _FilterSidebar();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    Widget section(String title, Widget child) => Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            color: cs.surfaceContainerHighest,
            border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
              const SizedBox(height: 10),
              child,
            ],
          ),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        section(
          "Price",
          Column(
            children: const [
              _CheckRow("Under ₹499"),
              _CheckRow("₹500–₹999"),
              _CheckRow("₹1000–₹1999"),
              _CheckRow("₹2000+"),
            ],
          ),
        ),
        const SizedBox(height: 12),
        section(
          "Finish",
          Column(
            children: const [
              _CheckRow("Gold"),
              _CheckRow("Rose gold"),
              _CheckRow("Oxidized"),
              _CheckRow("Silver"),
            ],
          ),
        ),
        const SizedBox(height: 12),
        FilledButton(onPressed: () {}, child: const Text("Apply Filters")),
      ],
    );
  }
}

class _CheckRow extends StatelessWidget {
  final String label;
  const _CheckRow(this.label);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(value: false, onChanged: (_) {}),
        Expanded(child: Text(label)),
      ],
    );
  }
}
