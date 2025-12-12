import 'package:flutter/material.dart';
import 'package:jewelry_desktop/pages/widgets/site_chrome.dart';
import 'package:jewelry_desktop/data/catalog.dart'; // ✅ demoProductDetails()
import 'widgets/product_card.dart';
import 'package:jewelry_desktop/models/product_detail.dart';
class BridalPage extends StatelessWidget {
  const BridalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    // ✅ Use ProductDetail for PDP navigation
    final all = demoProductDetails();
    final bridal = all.where((p) {
      final c = p.category.toLowerCase();
      return c.contains("bridal") || c.contains("wedding") || c.contains("set");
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
                        const _TopHero(
                          title: "Bridal Sets",
                          subtitle: "Wedding-ready kundan, polki & pearl sets — photo-ready finish.",
                          asset: "images/bridal_jewelry.png",
                        ),
                        const SizedBox(height: 16),
                        _ProductGrid(details: bridal),
                      ],
                    ),
                  ),
                  const SiteFooter(),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _TopHero extends StatelessWidget {
  final String title;
  final String subtitle;
  final String asset;
  const _TopHero({required this.title, required this.subtitle, required this.asset});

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
                Text(title, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                Text(subtitle, style: theme.textTheme.bodyLarge?.copyWith(color: cs.onSurfaceVariant)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: const [
                    _Pill(icon: Icons.local_shipping_outlined, label: "Ships fast"),
                    _Pill(icon: Icons.verified_outlined, label: "Premium finish"),
                    _Pill(icon: Icons.auto_awesome_outlined, label: "Set-ready"),
                  ],
                )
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
                errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.image_outlined, size: 54)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Pill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = Theme.of(context).colorScheme;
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

class _ProductGrid extends StatelessWidget {
  final List<ProductDetail> details;
  const _ProductGrid({required this.details});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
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
        itemBuilder: (context, i) => ProductCard(detail: details[i], tall: true),
      );
    });
  }
}
