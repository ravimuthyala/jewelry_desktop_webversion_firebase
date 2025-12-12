import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../state/order_store.dart';
import '../state/cart_store.dart'; // for CartLine

// ---------------- Filters & helpers ----------------

enum OrderFilter { all, processing, completed, cancelled }

String _filterLabel(OrderFilter f) {
  switch (f) {
    case OrderFilter.all:
      return "All orders";
    case OrderFilter.processing:
      return "Processing";
    case OrderFilter.completed:
      return "Completed";
    case OrderFilter.cancelled:
      return "Cancelled";
  }
}

bool _matchesFilter(String status, OrderFilter f) {
  final s = status.toLowerCase().trim();
  switch (f) {
    case OrderFilter.all:
      return true;
    case OrderFilter.processing:
      return s == "processing";
    case OrderFilter.completed:
      // treat these as completed
      return s == "completed" || s == "delivered" || s == "paid";
    case OrderFilter.cancelled:
      return s == "cancelled" || s == "canceled" || s == "failed";
  }
}

String _dateLabel(DateTime dt) {
  return DateFormat('MMM dd, yyyy').format(dt);
}

String _paymentLabel(String method) {
  switch (method.toLowerCase()) {
    case "card":
      return "Card";
    case "paypal":
      return "PayPal";
    default:
      return method;
  }
}

// ---------------- Main widget ----------------

class AccountOrdersPage extends StatefulWidget {
  const AccountOrdersPage({super.key});

  @override
  State<AccountOrdersPage> createState() => _AccountOrdersPageState();
}

class _AccountOrdersPageState extends State<AccountOrdersPage> {
  OrderFilter filter = OrderFilter.all;
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final orders = context.watch<OrderStore>().orders;
    final filtered = orders.where((o) => _matchesFilter(o.status, filter)).toList();

    if (selectedIndex >= filtered.length) selectedIndex = 0;
    final selected = filtered.isEmpty ? null : filtered[selectedIndex];

    Widget card({required Widget child}) => Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            color: cs.surfaceContainerHighest,
            border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
          ),
          child: child,
        );

    if (filtered.isEmpty) {
      return card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "My orders",
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            Text(
              "You don’t have any orders yet.",
              style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
            ),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: () {
                // TODO: Navigate to home / shopping
              },
              child: const Text("Start shopping"),
            ),
          ],
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, c) {
        final wide = c.maxWidth >= 980;

        // LEFT: order list
        final leftList = card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Order history",
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 6),
              Text(
                "${filtered.length} orders",
                style: theme.textTheme.labelMedium?.copyWith(color: cs.onSurfaceVariant),
              ),
              const SizedBox(height: 12),
              _OrdersFilterBar(
                value: filter,
                onChanged: (v) => setState(() {
                  filter = v;
                  selectedIndex = 0;
                }),
              ),
              const SizedBox(height: 12),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filtered.length,
                separatorBuilder: (_, __) =>
                    Divider(color: cs.outlineVariant.withOpacity(0.6), height: 18),
                itemBuilder: (context, i) {
                  final o = filtered[i];
                  final active = i == selectedIndex;

                  return InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => setState(() => selectedIndex = i),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color: active ? cs.primary.withOpacity(0.10) : Colors.white,
                        border: Border.all(
                          color: active
                              ? cs.primary.withOpacity(0.35)
                              : cs.outlineVariant.withOpacity(0.9),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: cs.surfaceContainerHighest,
                              border:
                                  Border.all(color: cs.outlineVariant.withOpacity(0.9)),
                            ),
                            child: const Icon(Icons.receipt_long_outlined),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Order #${o.id}",
                                  style: theme.textTheme.titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w900),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  "${_dateLabel(o.createdAt)} • ${o.lines.length} items",
                                  style: theme.textTheme.bodySmall
                                      ?.copyWith(color: cs.onSurfaceVariant),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              _StatusPill(status: o.status),
                              const SizedBox(height: 6),
                              Text(
                                "₹${o.total}",
                                style: theme.textTheme.titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w900),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );

        // RIGHT: selected order details
        final rightDetails = selected == null
            ? const SizedBox.shrink()
            : card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Order ID #${selected.id}",
                      style: theme.textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        _MetaChip(
                          icon: Icons.calendar_month_outlined,
                          label: _dateLabel(selected.createdAt),
                        ),
                        _MetaChip(
                          icon: Icons.local_shipping_outlined,
                          label: selected.status,
                        ),
                        _MetaChip(
                          icon: Icons.payments_outlined,
                          label: _paymentLabel(selected.paymentMethod),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Divider(color: cs.outlineVariant.withOpacity(0.6)),
                    const SizedBox(height: 12),

                    // items
                    for (final line in selected.lines) ...[
                      _OrderItemRow(line: line),
                      const SizedBox(height: 12),
                    ],

                    Divider(color: cs.outlineVariant.withOpacity(0.6)),
                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Text(
                          "Total",
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w900),
                        ),
                        const Spacer(),
                        Text(
                          "₹${selected.total}",
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w900),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        FilledButton.icon(
                          onPressed: () {
                            // TODO: track order
                          },
                          icon: const Icon(Icons.track_changes_outlined),
                          label: const Text("Track order"),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {
                            // TODO: invoice download
                          },
                          icon: const Icon(Icons.download_outlined),
                          label: const Text("Invoice"),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {
                            // TODO: help
                          },
                          icon: const Icon(Icons.support_agent_outlined),
                          label: const Text("Help"),
                        ),
                      ],
                    ),
                  ],
                ),
              );

        if (!wide) {
          return Column(
            children: [
              leftList,
              const SizedBox(height: 14),
              rightDetails,
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: 420, child: leftList),
            const SizedBox(width: 16),
            Expanded(child: rightDetails),
          ],
        );
      },
    );
  }
}

// ---------------- Item row & chips ----------------

class _OrderItemRow extends StatelessWidget {
  final CartLine line;
  const _OrderItemRow({required this.line});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = Theme.of(context).colorScheme;
    final p = line.product;

    final variantParts = <String>[];
    if (line.finish != null && line.finish!.trim().isNotEmpty) {
      variantParts.add("Finish: ${line.finish}");
    }
    if (line.size != null && line.size!.trim().isNotEmpty) {
      variantParts.add("Size: ${line.size}");
    }
    final variantText = variantParts.isEmpty ? null : variantParts.join(" • ");

    return Row(
      children: [
        Container(
          width: 86,
          height: 86,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: Colors.white,
            border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
          ),
          child: p.images.isEmpty
              ? const Icon(Icons.checkroom_outlined, size: 28)
              : ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Image.asset(
                    p.images.first,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.checkroom_outlined, size: 28),
                  ),
                ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                p.title,
                style: theme.textTheme.titleSmall
                    ?.copyWith(fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 4),
              Text(
                "Qty: ${line.qty}" +
                    (variantText != null ? " • $variantText" : ""),
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: cs.onSurfaceVariant),
              ),
              const SizedBox(height: 6),
              Text(
                "₹${p.price * line.qty}",
                style: theme.textTheme.titleSmall
                    ?.copyWith(fontWeight: FontWeight.w900),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _MetaChip({required this.icon, required this.label});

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
          Text(
            label,
            style: theme.textTheme.labelLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final String status;
  const _StatusPill({required this.status});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: cs.primary.withOpacity(0.10),
        border: Border.all(color: cs.primary.withOpacity(0.25)),
      ),
      child: Text(
        status,
        style: theme.textTheme.labelMedium
            ?.copyWith(fontWeight: FontWeight.w900),
      ),
    );
  }
}

// ---------------- Filter bar ----------------

class _OrdersFilterBar extends StatelessWidget {
  final OrderFilter value;
  final ValueChanged<OrderFilter> onChanged;

  const _OrdersFilterBar({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    Widget tab(OrderFilter f) {
      final active = value == f;

      return InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: () => onChanged(f),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: active ? cs.primary.withOpacity(0.14) : Colors.white,
            border: Border.all(
              color: active
                  ? cs.primary.withOpacity(0.45)
                  : cs.outlineVariant.withOpacity(0.9),
            ),
          ),
          child: Text(
            _filterLabel(f),
            style: theme.textTheme.labelLarge
                ?.copyWith(fontWeight: FontWeight.w900),
          ),
        ),
      );
    }

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        tab(OrderFilter.all),
        tab(OrderFilter.processing),
        tab(OrderFilter.completed),
        tab(OrderFilter.cancelled),
      ],
    );
  }
}
