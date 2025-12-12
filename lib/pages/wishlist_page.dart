import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/wishlist_store.dart';
import '../models/product_detail.dart';   // ✅ ProductDetail type from models
import '../data/catalog.dart';           // ✅ only demoProductDetails() functions

import 'widgets/site_chrome.dart';
import 'product_details_page.dart';
import '../state/cart_store.dart';


class WishlistPage extends StatelessWidget {
  const WishlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: cs.surface,
      body: Column(
        children: const [
          SiteHeader(),
          Expanded(child: SingleChildScrollView(child: WishlistPageBody())),
          SiteFooter(),
        ],
      ),
    );
  }
}

/// ✅ Reusable wishlist content (no header/footer)
class WishlistPageBody extends StatelessWidget {
  const WishlistPageBody({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final wishedIds = context.watch<WishlistStore>().ids;

    final allProducts = <ProductDetail>[
      ...demoProductDetails(),
      ...demoProductDetailsNewArrivals(),
    ];

    final wishedProducts = allProducts.where((p) => wishedIds.contains(p.id)).toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Wishlist",
                  style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
              const SizedBox(height: 12),

              if (wishedProducts.isEmpty)
                const _EmptyState(
                  title: "No saved items yet",
                  subtitle: "Tap the heart on any product to save it here.",
                  icon: Icons.favorite_border,
                )
              else
                LayoutBuilder(builder: (context, c) {
                  final cols = c.maxWidth >= 1100 ? 4 : (c.maxWidth >= 780 ? 3 : 2);

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: wishedProducts.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: cols,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 0.84,
                    ),
                    itemBuilder: (context, i) {
                      final p = wishedProducts[i];

                      return InkWell(
                        borderRadius: BorderRadius.circular(22),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => ProductDetailsPage(product: p)),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            color: cs.surfaceContainerHighest,
                            border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(18),
                                  child: p.images.isEmpty
                                      ? const Center(child: Icon(Icons.image_outlined, size: 40))
                                      : Image.asset(
                                          p.images.first,
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, __, ___) =>
                                              const Center(child: Icon(Icons.image_outlined, size: 40)),
                                        ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(p.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                              const SizedBox(height: 4),
                              Text("₹${p.price}",
                                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),

                              const SizedBox(height: 10),

                              // ✅ Remove + Add to Cart buttons
                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton.icon(
                                      onPressed: () => context.read<WishlistStore>().toggle(p.id),
                                      icon: const Icon(Icons.delete_outline, size: 18),
                                      label: const Text("Remove"),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: FilledButton.icon(
                                      onPressed: () {
                                        context.read<CartStore>().add(p, qty: 1);
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text("Added to cart: ${p.title}")),
                                        );
                                      },
                                      icon: const Icon(Icons.shopping_bag_outlined, size: 18),
                                      label: const Text("Add to Cart"),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }),
            ],
          ),
        ),
      ),
    );
  }
}


class _EmptyState extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  const _EmptyState({
    required this.title,
    required this.subtitle,
    required this.icon,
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
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              color: Colors.white,
              border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
            ),
            child: Icon(icon, size: 40),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
