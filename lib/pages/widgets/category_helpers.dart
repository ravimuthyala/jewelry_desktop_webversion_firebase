import 'package:flutter/material.dart';
import 'package:jewelry_desktop/web_app.dart'; // ✅ required for Product + demo lists

class BreadcrumbRow extends StatelessWidget {
  final List<String> items;
  final String last;
  final VoidCallback onHomeTap;

  const BreadcrumbRow({
    super.key,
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

class InfoPill extends StatelessWidget {
  final IconData icon;
  final String label;
  const InfoPill({super.key, required this.icon, required this.label});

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

class QuickChip extends StatelessWidget {
  final String label;
  const QuickChip(this.label, {super.key});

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

class SortDropdown extends StatelessWidget {
  const SortDropdown({super.key});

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

class FilterSidebar extends StatelessWidget {
  const FilterSidebar({super.key});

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
              CheckRow("Under ₹499"),
              CheckRow("₹500–₹999"),
              CheckRow("₹1000–₹1999"),
              CheckRow("₹2000+"),
            ],
          ),
        ),
        const SizedBox(height: 12),
        section(
          "Finish",
          Column(
            children: const [
              CheckRow("Gold"),
              CheckRow("Rose gold"),
              CheckRow("Oxidized"),
              CheckRow("Silver"),
            ],
          ),
        ),
        const SizedBox(height: 12),
        FilledButton(onPressed: () {}, child: const Text("Apply Filters")),
      ],
    );
  }
}

class CheckRow extends StatelessWidget {
  final String label;
  const CheckRow(this.label, {super.key});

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

List<Product> demoCategoryProducts(String title) {
  // Later you can switch based on title, for now just reuse existing demo lists
  return <Product>[
    ...demoNewArrivals(),
    ...demoProducts(),
  ];
}
