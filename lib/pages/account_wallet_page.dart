import 'package:flutter/material.dart';

class AccountWalletPage extends StatelessWidget {
  const AccountWalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Wallet balance card
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            color: cs.surfaceContainerHighest,
            border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Wallet Balance",
                  style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text("₹0.00",
                      style: theme.textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900)),
                  const SizedBox(width: 12),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(
                      "Usable on orders • non-transferable",
                      style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // chips
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _Pill(label: "Refund credits", cs: cs, theme: theme),
                  _Pill(label: "Promotional credits", cs: cs, theme: theme),
                  _Pill(label: "Gift card balance", cs: cs, theme: theme),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        LayoutBuilder(
          builder: (context, c) {
            final stacked = c.maxWidth < 900;
            if (stacked) {
              return Column(
                children: const [
                  _GiftCardCard(),
                  SizedBox(height: 16),
                  _TransactionsCard(),
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Expanded(flex: 3, child: _TransactionsCard()),
                SizedBox(width: 16),
                Expanded(flex: 2, child: _GiftCardCard()),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;
  final ColorScheme cs;
  final ThemeData theme;
  const _Pill({required this.label, required this.cs, required this.theme});

  @override
  Widget build(BuildContext context) {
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

class _GiftCardCard extends StatefulWidget {
  const _GiftCardCard();

  @override
  State<_GiftCardCard> createState() => _GiftCardCardState();
}

class _GiftCardCardState extends State<_GiftCardCard> {
  final controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Add Gift Card",
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 12),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: "Enter gift card code",
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: FilledButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Gift card applied (demo)")),
                );
              },
              child: const Text("Apply"),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Wallet is auto-applied at checkout.",
            style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 6),
          Text(
            "Expiry and usage terms apply.",
            style: theme.textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _TransactionsCard extends StatelessWidget {
  const _TransactionsCard();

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Recent transactions",
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: Colors.white,
              border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    _HeadCell("Date"),
                    _HeadCell("Description"),
                    _HeadCell("Amount"),
                    _HeadCell("Status"),
                    _HeadCell("Expiry"),
                  ],
                ),
                Divider(color: cs.outlineVariant.withOpacity(0.6)),
                const SizedBox(height: 18),
                Center(
                  child: Text(
                    "No recent transactions",
                    style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeadCell extends StatelessWidget {
  final String text;
  const _HeadCell(this.text);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Text(
        text,
        style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900),
      ),
    );
  }
}
