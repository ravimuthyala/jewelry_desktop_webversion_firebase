import 'package:flutter/material.dart';

class CommunicationPreferencesPage extends StatefulWidget {
  const CommunicationPreferencesPage({super.key});

  @override
  State<CommunicationPreferencesPage> createState() => _CommunicationPreferencesPageState();
}

class _CommunicationPreferencesPageState extends State<CommunicationPreferencesPage> {
  bool orderUpdates = true;
  bool marketingEmails = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    Widget toggleRow(String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
      return Row(
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
              const SizedBox(height: 2),
              Text(subtitle, style: theme.textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
            ]),
          ),
          Switch(value: value, onChanged: onChanged),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Communication preferences", style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 12),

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
              Text("Preferences", style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
              const SizedBox(height: 12),

              toggleRow(
                "Order updates on email",
                "Get shipping, delivery, and return updates.",
                orderUpdates,
                (v) => setState(() => orderUpdates = v),
              ),
              const SizedBox(height: 12),
              Divider(color: cs.outlineVariant.withOpacity(0.7)),
              const SizedBox(height: 12),

              toggleRow(
                "Marketing emails",
                "New launches, offers, and personalized recommendations.",
                marketingEmails,
                (v) => setState(() => marketingEmails = v),
              ),

              const SizedBox(height: 14),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton(
                  onPressed: () {
                    // TODO: save to Firestore per user UID
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Saved (TODO: persist to database)")),
                    );
                  },
                  child: const Text("Save"),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
