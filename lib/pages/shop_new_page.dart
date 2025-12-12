import 'package:flutter/material.dart';
import 'package:jewelry_desktop/pages/widgets/site_chrome.dart';
import 'package:jewelry_desktop/data/catalog.dart';
import 'package:jewelry_desktop/pages/widgets/product_card.dart';

class ShopNewPage extends StatelessWidget {
  const ShopNewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    // Uses your new arrivals dataset from web_app.dart:
    final products = demoProductDetailsNewArrivals();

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
                    BreadcrumbRow(
                      items: const ["Home", "New Arrivals"],
                      onTap: (i) {
                        Navigator.of(context).popUntil((r) => r.isFirst);
                      },
                    ),
                    const SizedBox(height: 10),

                    // Light header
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
                                  "New Arrivals",
                                  style: theme.textTheme.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "Fresh drops — earrings, kundan, oxidized, and statement accessories. Ready to ship.",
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
                                    _InfoPill(icon: Icons.local_shipping_outlined, label: "Ships in 24–48 hrs"),
                                    _InfoPill(icon: Icons.cached_rounded, label: "Easy returns"),
                                    _InfoPill(icon: Icons.currency_rupee, label: "Free ship ₹999+"),
                                  ],
                                )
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

                    // Main content layout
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
                                            _QuickChip("Kundan"),
                                            _QuickChip("Oxidized"),
                                            _QuickChip("Pearls"),
                                            _QuickChip("Bridal"),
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
                                          detail: products[i],
                                          tall: true,
                                        ),
                                      );
                                    },
                                  ),

                                  const SizedBox(height: 16),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      OutlinedButton.icon(
                                        onPressed: () {},
                                        icon: const Icon(Icons.chevron_left),
                                        label: const Text("Prev"),
                                      ),
                                      const SizedBox(width: 10),
                                      const _PagePill(active: true, label: "1"),
                                      const SizedBox(width: 8),
                                      const _PagePill(active: false, label: "2"),
                                      const SizedBox(width: 8),
                                      const _PagePill(active: false, label: "3"),
                                      const SizedBox(width: 10),
                                      OutlinedButton.icon(
                                        onPressed: () {},
                                        icon: const Icon(Icons.chevron_right),
                                        label: const Text("Next"),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 20),
                    const SiteFooter(),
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

/// ---- small widgets ----

class BreadcrumbRow extends StatelessWidget {
  final List<String> items;
  final void Function(int index) onTap;
  const BreadcrumbRow({super.key, required this.items, required this.onTap});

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

class _PagePill extends StatelessWidget {
  final bool active;
  final String label;
  const _PagePill({required this.active, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: active ? cs.primary.withOpacity(0.15) : Colors.white,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Text(label, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900)),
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
        section(
          "Occasion",
          Column(
            children: const [
              _CheckRow("Daily"),
              _CheckRow("Office"),
              _CheckRow("Festive"),
              _CheckRow("Bridal"),
            ],
          ),
        ),
        const SizedBox(height: 12),
        section(
          "Rating",
          Column(
            children: const [
              _CheckRow("4★ & above"),
              _CheckRow("3★ & above"),
            ],
          ),
        ),
        const SizedBox(height: 12),
        FilledButton(onPressed: () {}, child: const Text("Apply Filters")),
        const SizedBox(height: 10),
        TextButton(onPressed: () {}, child: const Text("Clear all")),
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
