import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:jewelry_desktop/models/product_detail.dart';
import 'package:jewelry_desktop/pages/product_details_page.dart';
import 'package:jewelry_desktop/state/wishlist_store.dart'; // ✅ add this

class ProductCard extends StatelessWidget {
  final ProductDetail detail;
  final bool tall;

  const ProductCard({
    super.key,
    required this.detail,
    this.tall = false,
  });

  void _open(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ProductDetailsPage(product: detail)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final discount =
        detail.mrp > detail.price ? (100 - (detail.price / detail.mrp * 100)).round() : 0;

    final wished = context.watch<WishlistStore>().isWished(detail.id);

    return InkWell(
      borderRadius: BorderRadius.circular(26),
      onTap: () => _open(context),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          color: cs.surfaceContainerHighest,
          border: Border.all(color: cs.outlineVariant.withOpacity(0.45)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: tall ? 1.20 : 1.35,
                child: Container(
                  margin: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    color: cs.surface,
                    border: Border.all(color: cs.outlineVariant.withOpacity(0.5)),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: (detail.images.isNotEmpty)
                            ? Image.asset(
                                detail.images.first,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    const Center(child: Icon(Icons.image_outlined, size: 46)),
                              )
                            : const Center(child: Icon(Icons.image_outlined, size: 46)),
                      ),

                      // ✅ Wishlist icon (top-right)
                      Positioned(
                        right: 10,
                        top: 10,
                        child: Material(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(999),
                          elevation: 1,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(999),
                            onTap: () {
                              context.read<WishlistStore>().toggle(detail.id);

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    wished ? "Removed from wishlist" : "Added to wishlist",
                                  ),
                                  duration: const Duration(milliseconds: 900),
                                ),
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(9),
                              child: Icon(
                                wished ? Icons.favorite : Icons.favorite_border,
                                color: wished ? cs.primary : cs.onSurfaceVariant,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      detail.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      detail.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          "₹${detail.price}",
                          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(width: 10),
                        if (detail.mrp > detail.price)
                          Text(
                            "₹${detail.mrp}",
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: cs.onSurfaceVariant,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        if (discount > 0) ...[
                          const SizedBox(width: 10),
                          Text(
                            "$discount% OFF",
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w900,
                              color: cs.primary,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: FilledButton.icon(
                        onPressed: () => _open(context), // you can change to add-to-cart later
                        icon: const Icon(Icons.shopping_bag_outlined, size: 18),
                        label: const Text("Add to Bag"),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
