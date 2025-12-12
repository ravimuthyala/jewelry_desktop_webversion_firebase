import 'package:flutter/material.dart';

class ReturnItem {
  final String id;
  final String productTitle;
  final String subtitle;
  final int price;
  final int qty;
  final String status; // e.g. "Pickup scheduled", "In progress", "Refunded"
  final String date;   // e.g. "Apr 5, 2024"
  final String image;  // asset path or url
  final String reason; // e.g. "Damaged item"
  final String refundMode; // e.g. "UPI", "Wallet"
  final int refundAmount;

  ReturnItem({
    required this.id,
    required this.productTitle,
    required this.subtitle,
    required this.price,
    required this.qty,
    required this.status,
    required this.date,
    required this.image,
    required this.reason,
    required this.refundMode,
    required this.refundAmount,
  });
}

class MyReturnsPage extends StatelessWidget {
  const MyReturnsPage({super.key});

  // Demo data (replace with Firestore later)
  List<ReturnItem> demoReturns() => [
        ReturnItem(
          id: "R1001",
          productTitle: "Pearl Kundan Studs",
          subtitle: "Gold • Kundan",
          price: 349,
          qty: 1,
          status: "In progress",
          date: "Apr 5, 2024",
          image: "assets/images/earrings.jpg",
          reason: "Damaged item",
          refundMode: "UPI",
          refundAmount: 349,
        ),
        ReturnItem(
          id: "R1002",
          productTitle: "Oxidized Bangles Set",
          subtitle: "Silver • Set of 6",
          price: 599,
          qty: 1,
          status: "Refunded",
          date: "Mar 20, 2024",
          image: "assets/images/bangles.jpg",
          reason: "Didn’t like the fit",
          refundMode: "Wallet",
          refundAmount: 599,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final returns = demoReturns();

    if (returns.isEmpty) {
      return _EmptyReturnsCard();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("My Returns", style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 10),
        Text(
          "Track your pickups and refunds.",
          style: theme.textTheme.bodyLarge?.copyWith(color: cs.onSurfaceVariant),
        ),
        const SizedBox(height: 14),

        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: returns.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, i) => _ReturnCard(item: returns[i]),
        ),
      ],
    );
  }
}

class _ReturnCard extends StatelessWidget {
  final ReturnItem item;
  const _ReturnCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    Color pillBg() {
      final s = item.status.toLowerCase();
      if (s.contains("refund")) return Colors.green.withOpacity(0.12);
      if (s.contains("progress")) return cs.primary.withOpacity(0.12);
      return cs.tertiary.withOpacity(0.12);
    }

    Color pillBorder() {
      final s = item.status.toLowerCase();
      if (s.contains("refund")) return Colors.green.withOpacity(0.35);
      if (s.contains("progress")) return cs.primary.withOpacity(0.35);
      return cs.tertiary.withOpacity(0.35);
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: cs.surfaceContainerHighest,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // image
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  width: 84,
                  height: 84,
                  color: Colors.white,
                  child: Image.asset(
                    item.image,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.image_outlined, size: 34),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // title + meta
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.productTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                    const SizedBox(height: 4),
                    Text(item.subtitle, style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      children: [
                        Text("Qty: ${item.qty}", style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800)),
                        Text("₹${item.price}", style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800)),
                      ],
                    )
                  ],
                ),
              ),

              const SizedBox(width: 10),

              // status pill
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  color: pillBg(),
                  border: Border.all(color: pillBorder()),
                ),
                child: Text(item.status, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900)),
              ),
            ],
          ),

          const SizedBox(height: 12),
          Divider(color: cs.outlineVariant.withOpacity(0.6)),
          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(
                child: _MetaLine(
                  icon: Icons.event_outlined,
                  label: "Requested",
                  value: item.date,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _MetaLine(
                  icon: Icons.assignment_return_outlined,
                  label: "Reason",
                  value: item.reason,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _MetaLine(
                  icon: Icons.currency_rupee,
                  label: "Refund",
                  value: "₹${item.refundAmount} • ${item.refundMode}",
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                height: 44,
                child: OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Open return details for ${item.id}")),
                    );
                  },
                  icon: const Icon(Icons.receipt_long_outlined, size: 18),
                  label: const Text("Details"),
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                height: 44,
                child: FilledButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Tracking pickup for ${item.id}")),
                    );
                  },
                  icon: const Icon(Icons.local_shipping_outlined, size: 18),
                  label: const Text("Track"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaLine extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _MetaLine({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Row(
      children: [
        Icon(icon, size: 18, color: cs.onSurfaceVariant),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: theme.textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
              const SizedBox(height: 2),
              Text(value, maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800)),
            ],
          ),
        )
      ],
    );
  }
}

class _EmptyReturnsCard extends StatelessWidget {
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
            child: const Icon(Icons.assignment_return_outlined, size: 40),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("No returns yet",
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 6),
                Text("When you request a return, you’ll see it here with tracking and refund info.",
                    style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
