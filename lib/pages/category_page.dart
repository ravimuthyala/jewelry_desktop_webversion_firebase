import 'package:flutter/material.dart';
import '../web_app.dart'; // DesktopHeader/DesktopFooter, ProductCard, Product

class CategoryPage extends StatelessWidget {
  final String title;
  const CategoryPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    // Simple demo filter (replace with real category filtering later)
    final products = _demoCategoryProducts(title);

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
                      items: const ["Home", "Jewelry", ""],
                      last: title,
                      onTap: (_) => Navigator.of(context).popUntil((r) => r.isFirst),
                    ),
                    const SizedBox(height: 10),

                    // Page header card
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
                                  "Curated $title styles — premium look, lightweight, and ready to ship.",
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
                          Container(
                            width: 420,
                            height: 140,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              color: Colors.white,
                              border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
                            ),
                            child: const Center(child: Icon(Icons.image_outlined, size: 54)),
                          )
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
                                            _QuickChip("Bestsellers"),
                                            _QuickChip("Lightweight"),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      _SortDropdown(
                                        value: "Newest",
                                        items: const ["Newest", "Price: Low", "Price: High", "Top Rated"],
                                        onChanged: (_) {},
                                      ),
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
                                      final cols = gc.maxWidth >= 1100 ? 4 : (gc.maxWidth >= 780 ? 3 : 2);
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
                                        itemBuilder: (context, i) => ProductCard(
                                          product: products[i],
                                          tall: true,
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            )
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

/// --- demo data by category (replace with real filtering later) ---
List<Product> _demoCategoryProducts(String title) {
  // You can map categories to different lists later.
  // For now, reuse bestsellers/new arrivals.
  final all = <Product>[
    ...demoNewArrivals(),
    ...demoProducts(), // make sure demoProducts() is public in web_app.dart
  ];
  return all;
}

/// ---- small UI helpers (kept inside this file) ----

class _BreadcrumbRow extends StatelessWidget {
  final List<String> items;
  final String last;
  final void Function(int index) onTap;
  const _BreadcrumbRow({required this.items, required this.last, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final list = [...items.where((e) => e.isNotEmpty), last];

    return Row(
      children: [
        for (int i = 0; i < list.length; i++) ...[
          InkWell(
            onTap: () => onTap(i),
            child: Text(
              list[i],
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: i == list.length - 1 ? cs.onSurface : cs.onSurfaceVariant,
              ),
            ),
          ),
          if (i != list.length - 1) ...[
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
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  const _SortDropdown({required this.value, required this.items, required this.onChanged});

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
          value: value,
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: onChanged,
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
