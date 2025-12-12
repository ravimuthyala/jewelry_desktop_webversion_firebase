import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class OrdersPage extends StatelessWidget {
  final User user;
  const OrdersPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    // Demo orders (replace with Firestore later)
    final orders = <_Order>[
      _Order(
        id: "LG-10293",
        date: DateTime.now().subtract(const Duration(days: 2)),
        status: _OrderStatus.delivered,
        total: 1299,
        items: const ["Kundan Pearl Choker Set", "Pearl Studs"],
      ),
      _Order(
        id: "LG-10241",
        date: DateTime.now().subtract(const Duration(days: 12)),
        status: _OrderStatus.shipped,
        total: 699,
        items: const ["Gold Finish Bangles (Set)"],
      ),
      _Order(
        id: "LG-10188",
        date: DateTime.now().subtract(const Duration(days: 28)),
        status: _OrderStatus.processing,
        total: 399,
        items: const ["Oxidized Jhumka Earrings"],
      ),
    ];

    return Scaffold(
      backgroundColor: cs.surface,
      body: Column(
        children: [
          const _AppHeader(title: "Orders"),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Breadcrumbs(
                        items: const ["Home", "Account", "Orders"],
                        onHome: () => Navigator.of(context).popUntil((r) => r.isFirst),
                      ),
                      const SizedBox(height: 14),

                      // Summary header
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: cs.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: cs.outlineVariant.withOpacity(0.55)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.receipt_long_outlined),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                "Your recent orders",
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w900,
                                    ),
                              ),
                            ),
                            SizedBox(
                              width: 320,
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: "Search by order id or item…",
                                  prefixIcon: const Icon(Icons.search),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                                  isDense: true,
                                ),
                                onChanged: (_) {
                                  // optional: implement filter
                                },
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Orders list
                      if (orders.isEmpty)
                        _EmptyState(
                          title: "No orders yet",
                          subtitle: "Once you place an order, it will appear here.",
                          buttonText: "Start shopping",
                          onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
                        )
                      else
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: orders.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 14),
                          itemBuilder: (context, i) => _OrderCard(order: orders[i]),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const _AppFooter(),
        ],
      ),
    );
  }
}

/// ---------- Models ----------
enum _OrderStatus { processing, shipped, delivered, cancelled }

class _Order {
  final String id;
  final DateTime date;
  final _OrderStatus status;
  final int total;
  final List<String> items;

  const _Order({
    required this.id,
    required this.date,
    required this.status,
    required this.total,
    required this.items,
  });
}

/// ---------- UI ----------
class _OrderCard extends StatelessWidget {
  final _Order order;
  const _OrderCard({required this.order});

  String _statusText() {
    switch (order.status) {
      case _OrderStatus.processing:
        return "Processing";
      case _OrderStatus.shipped:
        return "Shipped";
      case _OrderStatus.delivered:
        return "Delivered";
      case _OrderStatus.cancelled:
        return "Cancelled";
    }
  }

  IconData _statusIcon() {
    switch (order.status) {
      case _OrderStatus.processing:
        return Icons.hourglass_bottom_rounded;
      case _OrderStatus.shipped:
        return Icons.local_shipping_outlined;
      case _OrderStatus.delivered:
        return Icons.verified_outlined;
      case _OrderStatus.cancelled:
        return Icons.cancel_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: cs.outlineVariant.withOpacity(0.55)),
        boxShadow: const [
          BoxShadow(blurRadius: 18, offset: Offset(0, 12), color: Color(0x12000000)),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: cs.surfaceContainerHighest,
                  border: Border.all(color: cs.outlineVariant.withOpacity(0.55)),
                ),
                child: Icon(_statusIcon(), color: cs.onSurfaceVariant),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Order #${order.id}",
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${_statusText()} • ${_fmtDate(order.date)}",
                      style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              Text(
                "₹${order.total}",
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(color: cs.outlineVariant.withOpacity(0.55)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  order.items.join(" • "),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 12),
              OutlinedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Open details for ${order.id} (todo)")),
                  );
                },
                child: const Text("View details"),
              ),
              const SizedBox(width: 10),
              FilledButton.tonal(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Track ${order.id} (todo)")),
                  );
                },
                child: const Text("Track"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

String _fmtDate(DateTime d) {
  const months = [
    "Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"
  ];
  return "${d.day} ${months[d.month - 1]} ${d.year}";
}

class _EmptyState extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback onPressed;

  const _EmptyState({
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cs.outlineVariant.withOpacity(0.55)),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: cs.surface,
              border: Border.all(color: cs.outlineVariant.withOpacity(0.55)),
            ),
            child: const Icon(Icons.shopping_bag_outlined),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 4),
                Text(subtitle, style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
              ],
            ),
          ),
          FilledButton(onPressed: onPressed, child: Text(buttonText)),
        ],
      ),
    );
  }
}

/// ---------- Shared Header / Footer for pages ----------
class _AppHeader extends StatelessWidget {
  final String title;
  const _AppHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Material(
      elevation: 2,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        color: cs.surface,
        child: Row(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () => Navigator.of(context).popUntil((r) => r.isFirst),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      gradient: const LinearGradient(
                        colors: [Color(0xFFF5D48A), Color(0xFFE39AAE)],
                      ),
                    ),
                    child: const Icon(Icons.auto_awesome, size: 18),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "Luxe & Gleam",
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 18),
            Text(
              title,
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
            ),
            const Spacer(),
            OutlinedButton.icon(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back_rounded, size: 18),
              label: const Text("Back"),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppFooter extends StatelessWidget {
  const _AppFooter();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 18),
      color: theme.colorScheme.surfaceContainerHighest,
      child: Row(
        children: [
          Text("© ${DateTime.now().year} Luxe & Gleam Jewels"),
          const Spacer(),
          TextButton(onPressed: () {}, child: const Text("Privacy")),
          TextButton(onPressed: () {}, child: const Text("Terms")),
          TextButton(onPressed: () {}, child: const Text("Refunds")),
        ],
      ),
    );
  }
}

class _Breadcrumbs extends StatelessWidget {
  final List<String> items;
  final VoidCallback onHome;
  const _Breadcrumbs({required this.items, required this.onHome});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      children: [
        InkWell(
          onTap: onHome,
          borderRadius: BorderRadius.circular(10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.home_outlined, size: 18, color: cs.onSurfaceVariant),
              const SizedBox(width: 6),
              Text("Home", style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
            ],
          ),
        ),
        for (int i = 1; i < items.length; i++) ...[
          Text("•", style: theme.textTheme.labelLarge?.copyWith(color: cs.onSurfaceVariant)),
          Text(items[i], style: theme.textTheme.labelLarge?.copyWith(color: cs.onSurfaceVariant)),
        ],
      ]
    );
  }
}
