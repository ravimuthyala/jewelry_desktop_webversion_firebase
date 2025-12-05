import 'package:flutter/material.dart';

class CustomizationPage extends StatefulWidget {
  const CustomizationPage({super.key});

  @override
  State<CustomizationPage> createState() => _CustomizationPageState();
}

class _CustomizationPageState extends State<CustomizationPage> {
  String category = "Necklace";
  String finish = "Gold";
  String colorTone = "Warm";
  String occasion = "Festive";
  RangeValues budget = const RangeValues(399, 1499);
  bool lightweight = true;
  bool antiTarnish = true;

  final categories = const ["Necklace", "Earrings", "Rings", "Bangles", "Anklets"];
  final finishes = const ["Gold", "Rose Gold", "Oxidized", "Kundan/Polki", "Silver"];
  final tones = const ["Warm", "Cool", "Neutral"];
  final occasions = const ["Everyday", "Office", "Festive", "Wedding/Bridal", "Party"];

  List<_Rec> _recommendations() {
    // Simple demo recommendation logic (replace with real filtering later)
    final min = budget.start.round();
    final max = budget.end.round();

    final base = <_Rec>[
      _Rec("Classic $finish $category", "Best for $occasion • $colorTone tone", min + 150, "Trending"),
      _Rec("Minimal $category", "Lightweight pick • Premium finish", min + 250, "Bestseller"),
      _Rec("$finish Statement $category", "Photo-ready • Looks luxe", min + 500, "Hot"),
      _Rec("Everyday $category (Set)", "Easy to style • Value for money", min + 350, "Under ₹999"),
    ];

    return base
        .where((r) => r.price >= min && r.price <= max)
        .take(4)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final recs = _recommendations();

    return Scaffold(
      backgroundColor: cs.surface,
      appBar: AppBar(
        title: const Text("Customization"),
        elevation: 1,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // LEFT: Controls
                Expanded(
                  flex: 5,
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      color: cs.surfaceContainerHighest,
                      border: Border.all(color: cs.outlineVariant.withOpacity(0.5)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Design your look",
                            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                        const SizedBox(height: 6),
                        Text(
                          "Choose preferences and we’ll suggest pieces that match your vibe.",
                          style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                        ),
                        const SizedBox(height: 18),

                        _DropRow(
                          label: "Category",
                          value: category,
                          items: categories,
                          onChanged: (v) => setState(() => category = v),
                        ),
                        const SizedBox(height: 12),
                        _DropRow(
                          label: "Finish / Style",
                          value: finish,
                          items: finishes,
                          onChanged: (v) => setState(() => finish = v),
                        ),
                        const SizedBox(height: 12),
                        _DropRow(
                          label: "Color tone",
                          value: colorTone,
                          items: tones,
                          onChanged: (v) => setState(() => colorTone = v),
                        ),
                        const SizedBox(height: 12),
                        _DropRow(
                          label: "Occasion",
                          value: occasion,
                          items: occasions,
                          onChanged: (v) => setState(() => occasion = v),
                        ),
                        const SizedBox(height: 18),

                        Text("Budget (₹${budget.start.round()} – ₹${budget.end.round()})",
                            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                        RangeSlider(
                          values: budget,
                          min: 199,
                          max: 3999,
                          divisions: 38,
                          labels: RangeLabels("₹${budget.start.round()}", "₹${budget.end.round()}"),
                          onChanged: (v) => setState(() => budget = v),
                        ),

                        const SizedBox(height: 6),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text("Prefer lightweight pieces"),
                          value: lightweight,
                          onChanged: (v) => setState(() => lightweight = v),
                        ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text("Anti-tarnish plating preference"),
                          value: antiTarnish,
                          onChanged: (v) => setState(() => antiTarnish = v),
                        ),

                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: FilledButton.icon(
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("Saved preferences (demo).")),
                                  );
                                },
                                icon: const Icon(Icons.bookmark_add_outlined),
                                label: const Text("Save"),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  setState(() {
                                    category = "Necklace";
                                    finish = "Gold";
                                    colorTone = "Warm";
                                    occasion = "Festive";
                                    budget = const RangeValues(399, 1499);
                                    lightweight = true;
                                    antiTarnish = true;
                                  });
                                },
                                icon: const Icon(Icons.refresh_rounded),
                                label: const Text("Reset"),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 16),

                // RIGHT: Preview + Recommendations
                Expanded(
                  flex: 6,
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          color: cs.surface,
                          border: Border.all(color: cs.outlineVariant.withOpacity(0.5)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Your style summary",
                                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 10,
                                    runSpacing: 10,
                                    children: [
                                      _Pill(text: category),
                                      _Pill(text: finish),
                                      _Pill(text: "$colorTone tone"),
                                      _Pill(text: occasion),
                                      _Pill(text: "₹${budget.start.round()}–₹${budget.end.round()}"),
                                      _Pill(text: lightweight ? "Lightweight" : "Any weight"),
                                      _Pill(text: antiTarnish ? "Anti-tarnish" : "Any plating"),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 14),
                            Container(
                              width: 200,
                              height: 120,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                color: cs.surfaceContainerHighest,
                                border: Border.all(color: cs.outlineVariant.withOpacity(0.5)),
                              ),
                              child: const Center(
                                child: Icon(Icons.image_outlined, size: 44),
                              ),
                            )
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            color: cs.surfaceContainerHighest,
                            border: Border.all(color: cs.outlineVariant.withOpacity(0.5)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Recommended for you",
                                  style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                              const SizedBox(height: 6),
                              Text(
                                "Based on your selections (demo recommendations).",
                                style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                              ),
                              const SizedBox(height: 14),
                              Expanded(
                                child: ListView.separated(
                                  itemCount: recs.length,
                                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                                  itemBuilder: (context, i) => _RecCard(rec: recs[i]),
                                ),
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                child: FilledButton.icon(
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text("Coming next: add-to-bag flow.")),
                                    );
                                  },
                                  icon: const Icon(Icons.shopping_bag_outlined),
                                  label: const Text("Continue"),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DropRow extends StatelessWidget {
  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String> onChanged;

  const _DropRow({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        SizedBox(
          width: 140,
          child: Text(label, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
        ),
        Expanded(
          child: DropdownButtonFormField<String>(
            initialValue: value,
            items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (v) => onChanged(v ?? value),
            decoration: InputDecoration(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
              isDense: true,
            ),
          ),
        ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  const _Pill({required this.text});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: cs.surface,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.55)),
      ),
      child: Text(text, style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800)),
    );
  }
}

class _Rec {
  final String title;
  final String subtitle;
  final int price;
  final String badge;

  const _Rec(this.title, this.subtitle, this.price, this.badge);
}

class _RecCard extends StatelessWidget {
  final _Rec rec;
  const _RecCard({required this.rec});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: cs.surface,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.5)),
      ),
      child: Row(
        children: [
          Container(
            width: 78,
            height: 78,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: cs.surfaceContainerHighest,
              border: Border.all(color: cs.outlineVariant.withOpacity(0.5)),
            ),
            child: const Icon(Icons.image_outlined),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(rec.title,
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        color: cs.primaryContainer,
                      ),
                      child: Text(rec.badge,
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w900,
                            color: cs.onPrimaryContainer,
                          )),
                    )
                  ],
                ),
                const SizedBox(height: 4),
                Text(rec.subtitle, style: theme.textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                const SizedBox(height: 10),
                Text("₹${rec.price}", style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          FilledButton(
            onPressed: () {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text("Added “${rec.title}” (demo).")));
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }
}
