import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:jewelry_desktop/models/product_detail.dart';
import 'package:jewelry_desktop/pages/widgets/site_chrome.dart';
import '../state/cart_store.dart';
import '../state/wishlist_store.dart';

class ProductDetailsPage extends StatefulWidget {
  final ProductDetail product;
  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}
// Put this inside your ProductDetailsPage build (right column),
// after finishes selector (if any) and before Add to Bag.

class RingSizePicker extends StatelessWidget {
  final List<String> sizes; // e.g. ["6","7","8","9","10"]
  final String? value;
  final ValueChanged<String> onChanged;
  final VoidCallback onSizeGuide;

  const RingSizePicker({
    super.key,
    required this.sizes,
    required this.value,
    required this.onChanged,
    required this.onSizeGuide,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: cs.surfaceContainerHighest,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text("Ring size",
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
              const Spacer(),
              TextButton.icon(
                onPressed: onSizeGuide,
                icon: const Icon(Icons.straighten_outlined, size: 18),
                label: const Text("Size guide"),
              ),
            ],
          ),
          const SizedBox(height: 10),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: sizes.map((s) {
              final selected = value == s;
              return InkWell(
                borderRadius: BorderRadius.circular(999),
                onTap: () => onChanged(s),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: selected ? cs.primary.withOpacity(0.14) : Colors.white,
                    border: Border.all(
                      color: selected ? cs.primary.withOpacity(0.55) : cs.outlineVariant.withOpacity(0.9),
                    ),
                  ),
                  child: Text(
                    s,
                    style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int selectedImage = 0;
  int qty = 1;
  String? finish;
  String? size;
String? selectedRingSize;

bool get isRing => widget.product.category.toLowerCase().contains("ring");


  @override
void initState() {
  super.initState();
  finish = widget.product.finishes.isNotEmpty ? widget.product.finishes.first : null;

  // for non-ring products you can keep using dropdown size
  size = widget.product.sizes.isNotEmpty ? widget.product.sizes.first : null;

  // for rings, use ring size selection
  if (isRing && widget.product.sizes.isNotEmpty) {
    selectedRingSize = widget.product.sizes.first;
  }
}


  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final wished = context.watch<WishlistStore>().isWished(p.id);

    return Scaffold(
      backgroundColor: cs.surface,
      body: Column(
        children: [
          const SiteHeader(),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Breadcrumb
                        Row(
                          children: [
                            Icon(Icons.home_outlined, size: 18, color: cs.onSurfaceVariant),
                            const SizedBox(width: 8),
                            Text("Home", style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                            const SizedBox(width: 8),
                            Icon(Icons.chevron_right, size: 18, color: cs.onSurfaceVariant),
                            const SizedBox(width: 8),
                            Text(p.category,
                                style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                            const SizedBox(width: 8),
                            Icon(Icons.chevron_right, size: 18, color: cs.onSurfaceVariant),
                            const SizedBox(width: 8),
                            Text("Details",
                                style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w900)),
                          ],
                        ),
                        const SizedBox(height: 14),

                        LayoutBuilder(
                          builder: (context, c) {
                            final stacked = c.maxWidth < 980;
                            final gallery = _Gallery(
                              images: p.images,
                              selected: selectedImage,
                              onSelect: (i) => setState(() => selectedImage = i),
                              wished: wished,
                              onToggleWish: () => context.read<WishlistStore>().toggle(p.id),
                            );

                            final info = _InfoPanel(
                              product: p,

                              isRing: isRing,
                              selectedRingSize: selectedRingSize,
                              onRingSize: (v) => setState(() => selectedRingSize = v),
                              onRingGuide: () => showDialog(
                                context: context,
                                builder: (_) => const RingSizeGuideDialog(),
                              ),

                              finish: finish,
                              size: size,
                              qty: qty,
                              onFinish: (v) => setState(() => finish = v),
                              onSize: (v) => setState(() => size = v),
                              onQty: (v) => setState(() => qty = v),
                              onAddToCart: () {
                                // ✅ add to cart store
                                context.read<CartStore>().add(
                                  p,
                                  qty: qty,
                                  finish: finish,
                                  size: isRing ? selectedRingSize : size,
                                );

                                // ✅ message
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("Added to cart: ${p.title} x$qty"),
                                    action: SnackBarAction(
                                      label: "View cart",
                                      onPressed: () {
                                        // push your CartPage here if you want
                                        // Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CartPage()));
                                      },
                                    ),
                                  ),
                                );
                              },
                            );
                            if (stacked) {
                              return Column(
                                children: [
                                  gallery,
                                  const SizedBox(height: 16),
                                  info,
                                ],
                              );
                            }
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(flex: 6, child: gallery),
                                const SizedBox(width: 18),
                                Expanded(flex: 4, child: info),
                              ],
                            );
                          },
                        ),

                        const SizedBox(height: 22),
                        const SiteFooter(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class RingSizeGuideDialog extends StatelessWidget {
  const RingSizeGuideDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Container(
        width: 560,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: cs.surface,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text("Ring size guide",
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded),
                )
              ],
            ),
            const SizedBox(height: 6),
            Text(
              "Tip: Measure the inner diameter of a ring that fits you, or wrap a thread around your finger and measure the length.",
              style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
            ),
            const SizedBox(height: 14),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: cs.surfaceContainerHighest,
                border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
              ),
              child: Column(
                children: const [
                  _GuideRow("Size", "Diameter (mm)", "Circumference (mm)"),
                  Divider(),
                  _GuideRow("6", "16.5", "51.9"),
                  _GuideRow("7", "17.3", "54.4"),
                  _GuideRow("8", "18.1", "56.9"),
                  _GuideRow("9", "18.9", "59.5"),
                  _GuideRow("10", "19.8", "62.1"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GuideRow extends StatelessWidget {
  final String a, b, c;
  const _GuideRow(this.a, this.b, this.c);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(width: 70, child: Text(a, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900))),
          Expanded(child: Text(b, style: theme.textTheme.bodyMedium)),
          Expanded(child: Text(c, style: theme.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}

class _Gallery extends StatelessWidget {
  final List<String> images;
  final int selected;
  final ValueChanged<int> onSelect;

  final bool wished;
  final VoidCallback onToggleWish;

  const _Gallery({
    required this.images,
    required this.selected,
    required this.onSelect,
    required this.wished,
    required this.onToggleWish,
  });

  bool _isNetwork(String path) => path.startsWith("http://") || path.startsWith("https://");

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    Widget img(String path, {BoxFit fit = BoxFit.cover}) {
      if (_isNetwork(path)) {
        return Image.network(path, fit: fit, errorBuilder: (_, __, ___) => const Icon(Icons.image_outlined, size: 48));
      }
      return Image.asset(path, fit: fit, errorBuilder: (_, __, ___) => const Icon(Icons.image_outlined, size: 48));
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: cs.surfaceContainerHighest,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: LayoutBuilder(
        builder: (context, c) {
          final thumbW = c.maxWidth < 520 ? 72.0 : 86.0;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // thumbnails (left)
              SizedBox(
                width: thumbW,
                child: Column(
                  children: [
                    for (int i = 0; i < images.length; i++) ...[
                      InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => onSelect(i),
                        child: Container(
                          height: thumbW,
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.white,
                            border: Border.all(
                              color: i == selected ? cs.primary.withOpacity(0.55) : cs.outlineVariant.withOpacity(0.9),
                              width: i == selected ? 2 : 1,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: img(images[i]),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ],
                ),
              ),

              const SizedBox(width: 14),

              // main image
              Expanded(
                child: Stack(
                  children: [
                    AspectRatio(
                      aspectRatio: 1.0,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(22),
                        child: Container(
                          color: Colors.white,
                          child: img(images[selected], fit: BoxFit.cover),
                        ),
                      ),
                    ),

                    // wishlist icon overlay
                    Positioned(
                      right: 14,
                      top: 14,
                      child: Material(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(999),
                        elevation: 1,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(999),
                          onTap: onToggleWish,
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Icon(
                              wished ? Icons.favorite : Icons.favorite_border,
                              color: wished ? cs.primary : cs.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _InfoPanel extends StatelessWidget {
  final ProductDetail product;

  final bool isRing;
  final String? selectedRingSize;
  final ValueChanged<String> onRingSize;
  final VoidCallback onRingGuide;

  final String? finish;
  final String? size;
  final int qty;

  final ValueChanged<String> onFinish;
  final ValueChanged<String> onSize;
  final ValueChanged<int> onQty;
  final VoidCallback onAddToCart;

  const _InfoPanel({
    required this.product,

    required this.isRing,
    required this.selectedRingSize,
    required this.onRingSize,
    required this.onRingGuide,

    required this.finish,
    required this.size,
    required this.qty,
    required this.onFinish,
    required this.onSize,
    required this.onQty,
    required this.onAddToCart,
  });


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final p = product;

    Widget dd({
      required String label,
      required String value,
      required List<String> items,
      required ValueChanged<String> onChanged,
    }) {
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
            onChanged: (v) {
              if (v != null) onChanged(v);
            },
          ),
        ),
      );
    }

    Widget qtyPicker() {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: qty > 1 ? () => onQty(qty - 1) : null,
              icon: const Icon(Icons.remove),
              tooltip: "Decrease",
            ),
            Text("$qty", style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
            IconButton(
              onPressed: () => onQty(qty + 1),
              icon: const Icon(Icons.add),
              tooltip: "Increase",
            ),
          ],
        ),
      );
    }

    final save = p.mrp > p.price ? (p.mrp - p.price) : 0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: cs.surfaceContainerHighest,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(p.category.toUpperCase(),
              style: theme.textTheme.labelLarge?.copyWith(
                color: cs.onSurfaceVariant,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.6,
              )),
          const SizedBox(height: 8),
          Text(p.title, style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          Text(p.subtitle, style: theme.textTheme.bodyLarge?.copyWith(color: cs.onSurfaceVariant)),

          const SizedBox(height: 14),

          Row(
            children: [
              Text("₹${p.price}", style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
              const SizedBox(width: 10),
              if (p.mrp > p.price)
                Text(
                  "₹${p.mrp}",
                  style: theme.textTheme.titleMedium?.copyWith(
                    decoration: TextDecoration.lineThrough,
                    color: cs.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  color: cs.primary.withOpacity(0.12),
                  border: Border.all(color: cs.primary.withOpacity(0.35)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star_rounded, size: 18),
                    const SizedBox(width: 6),
                    Text("${p.rating}", style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900)),
                  ],
                ),
              )
            ],
          ),

          if (save > 0) ...[
            const SizedBox(height: 6),
            Text("You save ₹$save", style: theme.textTheme.labelLarge?.copyWith(color: cs.primary, fontWeight: FontWeight.w900)),
          ],

          const SizedBox(height: 14),
          Divider(color: cs.outlineVariant.withOpacity(0.6)),
          const SizedBox(height: 14),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (p.finishes.isNotEmpty && finish != null) ...[
                Text("Finish:", style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900)),
                dd(label: "Finish", value: finish!, items: p.finishes, onChanged: onFinish),
              ],
              // ✅ Non-ring products: normal size dropdown
              if (!isRing && p.sizes.isNotEmpty && size != null) ...[
                Text("Size:", style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900)),
                dd(label: "Size", value: size!, items: p.sizes, onChanged: onSize),
              ],
              Text("Qty:", style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900)),
              qtyPicker(),
            ],
          ),
            if (isRing && p.sizes.isNotEmpty) ...[
              const SizedBox(height: 14),
              RingSizePicker(
                sizes: p.sizes,
                value: selectedRingSize,
                onChanged: onRingSize,
                onSizeGuide: onRingGuide,
              ),
            ],

          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              onPressed: () {
                if (isRing && (selectedRingSize == null || selectedRingSize!.isEmpty)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please select a ring size.")),
                  );
                  return;
                }
                onAddToCart();
              },
              child: const Text("Add to cart"),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.local_shipping_outlined, size: 18, color: cs.onSurfaceVariant),
              const SizedBox(width: 8),
              Text("Free shipping over ₹999", style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
            ],
          ),

          if (p.description.trim().isNotEmpty) ...[
            const SizedBox(height: 14),
            Divider(color: cs.outlineVariant.withOpacity(0.6)),
            const SizedBox(height: 12),
            Text("Description", style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
            const SizedBox(height: 6),
            Text(p.description, style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant, height: 1.4)),
          ],
        ],
      ),
    );
  }
}
