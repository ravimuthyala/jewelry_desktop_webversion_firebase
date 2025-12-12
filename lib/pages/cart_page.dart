import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/cart_store.dart';
import 'widgets/site_chrome.dart';
import 'checkout_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final cart = context.watch<CartStore>();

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
                        Text("Cart", style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
                        const SizedBox(height: 12),

                        if (cart.items.isEmpty)
                          Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(26),
                              color: cs.surfaceContainerHighest,
                              border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 80, height: 80,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(22),
                                    color: Colors.white,
                                    border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
                                  ),
                                  child: const Icon(Icons.shopping_bag_outlined, size: 40),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Text(
                                    "Your cart is empty.\nAdd something you love ✨",
                                    style: theme.textTheme.bodyLarge?.copyWith(color: cs.onSurfaceVariant),
                                  ),
                                )
                              ],
                            ),
                          )
                        else
                          Column(
                            children: [
                              for (int i = 0; i < cart.items.length; i++) ...[
                                _CartLineTile(index: i),
                                const SizedBox(height: 12),
                              ],
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(22),
                                        color: cs.surfaceContainerHighest,
                                        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text("Subtotal", style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                                          const SizedBox(height: 6),
                                          Text("₹${cart.subtotal}", style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
                                          const SizedBox(height: 12),
                                          SizedBox(
                                            width: double.infinity,
                                            height: 48,
                                            child: FilledButton(
                                              onPressed: () {
                                                Navigator.of(context).push(
                                                  MaterialPageRoute(builder: (_) => const CheckoutPage()),
                                                );
                                              },
                                              child: const Text("Checkout"),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),

                        const SizedBox(height: 20),
                        const SiteFooter(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class _CartLineTile extends StatelessWidget {
  final int index;
  const _CartLineTile({required this.index});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final cart = context.watch<CartStore>();
    final line = cart.items[index];
    final p = line.product;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: cs.surfaceContainerHighest,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: SizedBox(
              width: 92,
              height: 92,
              child: p.images.isEmpty
                  ? const Center(child: Icon(Icons.image_outlined))
                  : Image.asset(p.images.first, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.image_outlined))),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 4),
                Text("₹${p.price}", style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _QtyPicker(
                      qty: line.qty,
                      onMinus: () => cart.setQty(index, line.qty - 1),
                      onPlus: () => cart.setQty(index, line.qty + 1),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => cart.removeLineAt(index),
                      icon: const Icon(Icons.delete_outline, size: 18),
                      label: const Text("Remove"),
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QtyPicker extends StatelessWidget {
  final int qty;
  final VoidCallback onMinus;
  final VoidCallback onPlus;
  const _QtyPicker({required this.qty, required this.onMinus, required this.onPlus});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(onPressed: qty > 1 ? onMinus : null, icon: const Icon(Icons.remove)),
          Text("$qty", style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
          IconButton(onPressed: onPlus, icon: const Icon(Icons.add)),
        ],
      ),
    );
  }
}
