import 'package:flutter/material.dart';
import 'package:jewelry_desktop/pages/widgets/site_chrome.dart';
import 'package:jewelry_desktop/data/catalog.dart'; // ✅ demoProductDetails()
import 'widgets/product_card.dart';
import 'package:jewelry_desktop/models/product_detail.dart';
enum BuilderStartMode { jewelry, occasion, outfit }
enum MatchMode { best, budget, upgrade }

class BuildASetPage extends StatefulWidget {
  const BuildASetPage({super.key});

  @override
  State<BuildASetPage> createState() => _BuildASetPageState();
}

class _BuildASetPageState extends State<BuildASetPage> {
  BuilderStartMode startMode = BuilderStartMode.jewelry;

  // Filters / picks
  String finish = "Gold";
  String budget = "₹0–₹1999";
  String stone = "White";
  bool lightweight = true;

  // Occasion / outfit
  String occasion = "Bridal";
  String outfitColor = "Red";

  // Stepper
  int step = 0; // 0 necklace, 1 earrings, 2 bangles/add-on
  MatchMode matchMode = MatchMode.best;

  ProductDetail? necklace;
  ProductDetail? earrings;
  ProductDetail? bangles;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    // ✅ Use real details dataset (or your catalog later)
    final all = demoProductDetails();

    // Category pools (simple keyword matching; tune as you like)
    final necklaceOptions = all.where((p) {
      final c = p.category.toLowerCase();
      return c.contains("necklace") || c.contains("choker") || c.contains("haram");
    }).toList();

    final earringOptions = all.where((p) {
      final c = p.category.toLowerCase();
      return c.contains("earring") || c.contains("jhumka") || c.contains("stud");
    }).toList();

    final bangleOptions = all.where((p) {
      final c = p.category.toLowerCase();
      return c.contains("bangle") || c.contains("bracelet") || c.contains("kada") || c.contains("accessor");
    }).toList();

    final total = (necklace?.price ?? 0) + (earrings?.price ?? 0) + (bangles?.price ?? 0);

    final effectiveFinish = _effectiveFinish();
    final effectiveBudget = _effectiveBudget();

    final rawList = step == 0
        ? necklaceOptions
        : step == 1
            ? earringOptions
            : bangleOptions;

    final list = _applyAllFiltersAndSort(
      rawList,
      budget: effectiveBudget,
      matchMode: matchMode,
    );

    return Scaffold(
      backgroundColor: cs.surface,
      body: Column(
        children: [
          const SiteHeader(),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _TopHero(onReset: _resetAll),
                    const SizedBox(height: 14),

                    _StartModeTabs(
                      value: startMode,
                      onChanged: (v) {
                        setState(() {
                          startMode = v;
                          _autoApplyByMode();
                        });
                      },
                    ),
                    const SizedBox(height: 12),

                    if (startMode == BuilderStartMode.occasion) ...[
                      _OccasionPicker(
                        value: occasion,
                        onChanged: (v) => setState(() {
                          occasion = v;
                          _autoApplyByMode();
                        }),
                      ),
                      const SizedBox(height: 12),
                    ],
                    if (startMode == BuilderStartMode.outfit) ...[
                      _OutfitPicker(
                        outfitColor: outfitColor,
                        onOutfitChanged: (v) => setState(() {
                          outfitColor = v;
                          _autoApplyByMode();
                        }),
                        finish: finish,
                        onFinishChanged: (v) => setState(() => finish = v),
                      ),
                      const SizedBox(height: 12),
                    ],

                    LayoutBuilder(
                      builder: (context, c) {
                        final showRight = c.maxWidth >= 1050;
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 7,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _BuilderStepper(
                                    step: step,
                                    onStepTap: (s) => setState(() => step = s),
                                  ),
                                  const SizedBox(height: 12),

                                  _FiltersBar(
                                    finishValue: finish,
                                    onFinishChanged: (v) => setState(() => finish = v),
                                    budgetValue: budget,
                                    onBudgetChanged: (v) => setState(() => budget = v),
                                    stoneValue: stone,
                                    onStoneChanged: (v) => setState(() => stone = v),
                                    lightweight: lightweight,
                                    onLightweightToggle: () => setState(() => lightweight = !lightweight),
                                    effectiveFinish: effectiveFinish,
                                    effectiveBudget: effectiveBudget,
                                    startMode: startMode,
                                  ),
                                  const SizedBox(height: 12),

                                  _MatchTabs(
                                    value: matchMode,
                                    onChanged: (m) => setState(() => matchMode = m),
                                  ),
                                  const SizedBox(height: 12),

                                  _StepPanel(
                                    title: step == 0
                                        ? "Step 1: Select Necklace"
                                        : step == 1
                                            ? "Step 2: Select Earrings"
                                            : "Step 3: Select Bangles / Add-on",
                                    subtitle: "Tap a product to add it to your set. (Card click opens product page.)",
                                    child: LayoutBuilder(
                                      builder: (context, gc) {
                                        final cols = gc.maxWidth >= 980 ? 4 : (gc.maxWidth >= 720 ? 3 : 2);
                                        return GridView.builder(
                                          shrinkWrap: true,
                                          physics: const NeverScrollableScrollPhysics(),
                                          itemCount: list.length,
                                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: cols,
                                            crossAxisSpacing: 14,
                                            mainAxisSpacing: 14,
                                            childAspectRatio: 0.84,
                                          ),
                                          itemBuilder: (context, i) {
                                            final p = list[i];
                                            final selected = (step == 0 && necklace?.id == p.id) ||
                                                (step == 1 && earrings?.id == p.id) ||
                                                (step == 2 && bangles?.id == p.id);

                                            return _SelectableProductCard(
                                              detail: p,
                                              selected: selected,
                                              // ✅ Select without blocking PDP navigation
                                              onSelect: () {
                                                setState(() {
                                                  if (step == 0) necklace = p;
                                                  if (step == 1) earrings = p;
                                                  if (step == 2) bangles = p;
                                                  if (step < 2) step += 1;
                                                });
                                              },
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (showRight) ...[
                              const SizedBox(width: 16),
                              Expanded(
                                flex: 3,
                                child: _SetPreviewCard(
                                  necklace: necklace,
                                  earrings: earrings,
                                  bangles: bangles,
                                  total: total,
                                  finish: effectiveFinish,
                                  onRemoveNecklace: () => setState(() => necklace = null),
                                  onRemoveEarrings: () => setState(() => earrings = null),
                                  onRemoveBangles: () => setState(() => bangles = null),
                                  onAddToBag: _addSetToBag,
                                ),
                              ),
                            ],
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 18),

                    LayoutBuilder(builder: (context, c) {
                      if (c.maxWidth >= 1050) return const SizedBox.shrink();
                      return _SetPreviewCard(
                        necklace: necklace,
                        earrings: earrings,
                        bangles: bangles,
                        total: total,
                        finish: _effectiveFinish(),
                        onRemoveNecklace: () => setState(() => necklace = null),
                        onRemoveEarrings: () => setState(() => earrings = null),
                        onRemoveBangles: () => setState(() => bangles = null),
                        onAddToBag: _addSetToBag,
                      );
                    }),

                    const SizedBox(height: 20),
                    const SiteFooter(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _addSetToBag() {
    final missing = <String>[];
    if (necklace == null) missing.add("necklace");
    if (earrings == null) missing.add("earrings");
    if (bangles == null) missing.add("bangles/add-on");

    if (missing.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please select: ${missing.join(", ")}")),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Added set to bag • Total ₹${(necklace!.price + earrings!.price + bangles!.price)}")),
    );
  }

  // ---------- Mode presets ----------
  void _autoApplyByMode() {
    if (startMode == BuilderStartMode.jewelry) return;

    if (startMode == BuilderStartMode.occasion) {
      switch (occasion) {
        case "Bridal":
          finish = "Gold";
          stone = "White";
          budget = "₹1000–₹1999";
          lightweight = false;
          break;
        case "Festive":
          finish = "Gold";
          stone = "White";
          budget = "₹500–₹999";
          lightweight = true;
          break;
        case "Party":
          finish = "Rose gold";
          stone = "White";
          budget = "₹500–₹999";
          lightweight = true;
          break;
        case "Office":
          finish = "Gold";
          stone = "Pearl";
          budget = "Under ₹499";
          lightweight = true;
          break;
        case "Daily":
          finish = "Gold";
          stone = "Pearl";
          budget = "Under ₹499";
          lightweight = true;
          break;
        case "Mehendi":
          finish = "Gold";
          stone = "Emerald";
          budget = "₹500–₹999";
          lightweight = true;
          break;
      }
    }

    if (startMode == BuilderStartMode.outfit) {
      switch (outfitColor) {
        case "Red":
          stone = "White";
          finish = "Gold";
          break;
        case "Green":
          stone = "Emerald";
          finish = "Gold";
          break;
        case "Black":
          stone = "White";
          finish = "Oxidized";
          break;
        case "Pastel":
          stone = "Pearl";
          finish = "Rose gold";
          break;
        case "Gold":
          stone = "White";
          finish = "Gold";
          break;
        case "Blue":
          stone = "White";
          finish = "Silver";
          break;
      }
    }
  }

  String _effectiveFinish() => finish;
  String _effectiveBudget() => budget;

  void _resetAll() {
    setState(() {
      startMode = BuilderStartMode.jewelry;
      finish = "Gold";
      budget = "₹0–₹1999";
      stone = "White";
      lightweight = true;
      occasion = "Bridal";
      outfitColor = "Red";
      matchMode = MatchMode.best;
      step = 0;
      necklace = null;
      earrings = null;
      bangles = null;
    });
  }
}

/// ---------------------------
/// Top hero
/// ---------------------------
class _TopHero extends StatelessWidget {
  final VoidCallback onReset;
  const _TopHero({required this.onReset});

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
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                "Build a Set",
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900, letterSpacing: -0.5),
              ),
              const SizedBox(height: 6),
              Text(
                "Start with jewelry, an occasion, or your outfit color — we’ll help you create a designer-like set.",
                style: theme.textTheme.bodyLarge?.copyWith(color: cs.onSurfaceVariant, height: 1.3),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: const [
                  _InfoPill(icon: Icons.auto_awesome_outlined, label: "Finish match"),
                  _InfoPill(icon: Icons.flash_on_outlined, label: "Fast checkout"),
                  _InfoPill(icon: Icons.currency_rupee, label: "Budget friendly"),
                ],
              ),
            ]),
          ),
          const SizedBox(width: 14),
          FilledButton.tonal(onPressed: onReset, child: const Text("Start Over")),
        ],
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = Theme.of(context).colorScheme;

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
          Text(label, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

/// ---------------------------
/// Start mode tabs
/// ---------------------------
class _StartModeTabs extends StatelessWidget {
  final BuilderStartMode value;
  final ValueChanged<BuilderStartMode> onChanged;

  const _StartModeTabs({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    Widget tab(BuilderStartMode v, String title, String subtitle, IconData icon) {
      final active = value == v;
      return Expanded(
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () => onChanged(v),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              color: active ? cs.primary.withOpacity(0.10) : cs.surfaceContainerHighest,
              border: Border.all(color: active ? cs.primary.withOpacity(0.45) : cs.outlineVariant.withOpacity(0.9)),
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white,
                    border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
                  ),
                  child: Icon(icon, color: active ? cs.primary : cs.onSurfaceVariant),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
                    const SizedBox(height: 2),
                    Text(subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                  ]),
                )
              ],
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        tab(BuilderStartMode.jewelry, "Start with Jewelry", "Pick necklace → earrings → add-ons",
            Icons.workspace_premium_outlined),
        const SizedBox(width: 12),
        tab(BuilderStartMode.occasion, "Start with Occasion", "Bridal / festive / office looks", Icons.celebration_outlined),
        const SizedBox(width: 12),
        tab(BuilderStartMode.outfit, "Start with Outfit", "Choose color + finish suggestions", Icons.palette_outlined),
      ],
    );
  }
}

/// ---------------------------
/// Occasion picker
/// ---------------------------
class _OccasionPicker extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;

  const _OccasionPicker({required this.value, required this.onChanged});

  static const options = ["Bridal", "Festive", "Party", "Office", "Daily", "Mehendi"];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: cs.surfaceContainerHighest,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Pick an occasion", style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final o in options)
                InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: () => onChanged(o),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      color: o == value ? cs.primary.withOpacity(0.14) : Colors.white,
                      border: Border.all(
                        color: o == value ? cs.primary.withOpacity(0.5) : cs.outlineVariant.withOpacity(0.9),
                      ),
                    ),
                    child: Text(o, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900)),
                  ),
                )
            ],
          ),
        ],
      ),
    );
  }
}

/// ---------------------------
/// Outfit picker
/// ---------------------------
class _OutfitPicker extends StatelessWidget {
  final String outfitColor;
  final ValueChanged<String> onOutfitChanged;

  final String finish;
  final ValueChanged<String> onFinishChanged;

  const _OutfitPicker({
    required this.outfitColor,
    required this.onOutfitChanged,
    required this.finish,
    required this.onFinishChanged,
  });

  static const outfitOptions = ["Red", "Green", "Black", "Pastel", "Gold", "Blue"];
  static const finishOptions = ["Gold", "Rose gold", "Oxidized", "Silver"];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = Theme.of(context).colorScheme;

    Widget chip(String v, bool active, VoidCallback onTap) {
      return InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: active ? cs.primary.withOpacity(0.14) : Colors.white,
            border: Border.all(color: active ? cs.primary.withOpacity(0.5) : cs.outlineVariant.withOpacity(0.9)),
          ),
          child: Text(v, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900)),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: cs.surfaceContainerHighest,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Choose your outfit color", style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [for (final o in outfitOptions) chip(o, o == outfitColor, () => onOutfitChanged(o))],
          ),
          const SizedBox(height: 12),
          Text("Preferred finish", style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [for (final f in finishOptions) chip(f, f == finish, () => onFinishChanged(f))],
          ),
        ],
      ),
    );
  }
}

/// ---------------------------
/// Stepper
/// ---------------------------
class _BuilderStepper extends StatelessWidget {
  final int step;
  final ValueChanged<int> onStepTap;
  const _BuilderStepper({required this.step, required this.onStepTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    Widget item(int i, String label, IconData icon) {
      final active = step == i;
      return InkWell(
        onTap: () => onStepTap(i),
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: active ? cs.primary.withOpacity(0.14) : Colors.white,
            border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: active ? cs.primary : cs.onSurfaceVariant),
              const SizedBox(width: 10),
              Text(label, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900)),
            ],
          ),
        ),
      );
    }

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        item(0, "Necklace", Icons.workspace_premium_outlined),
        item(1, "Earrings", Icons.earbuds),
        item(2, "Bangles/Add-on", Icons.circle_outlined),
      ],
    );
  }
}

/// ---------------------------
/// Filter bar
/// ---------------------------
class _FiltersBar extends StatelessWidget {
  final String finishValue;
  final ValueChanged<String> onFinishChanged;

  final String budgetValue;
  final ValueChanged<String> onBudgetChanged;

  final String stoneValue;
  final ValueChanged<String> onStoneChanged;

  final bool lightweight;
  final VoidCallback onLightweightToggle;

  final String effectiveFinish;
  final String effectiveBudget;
  final BuilderStartMode startMode;

  const _FiltersBar({
    required this.finishValue,
    required this.onFinishChanged,
    required this.budgetValue,
    required this.onBudgetChanged,
    required this.stoneValue,
    required this.onStoneChanged,
    required this.lightweight,
    required this.onLightweightToggle,
    required this.effectiveFinish,
    required this.effectiveBudget,
    required this.startMode,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    Widget dd({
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

    final hint = startMode == BuilderStartMode.jewelry
        ? "Tip: Use filters to match finish & budget."
        : "Tip: Mode presets are applied; you can still adjust filters.";

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: cs.surfaceContainerHighest,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text("Filters:", style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900)),
              dd(
                value: finishValue,
                items: const ["Gold", "Rose gold", "Oxidized", "Silver"],
                onChanged: onFinishChanged,
              ),
              dd(
                value: budgetValue,
                items: const ["₹0–₹1999", "Under ₹499", "₹500–₹999", "₹1000–₹1999", "₹2000+"],
                onChanged: onBudgetChanged,
              ),
              dd(
                value: stoneValue,
                items: const ["White", "Emerald", "Ruby", "Pearl", "Multi"],
                onChanged: onStoneChanged,
              ),
              OutlinedButton.icon(
                onPressed: onLightweightToggle,
                icon: Icon(lightweight ? Icons.spa_outlined : Icons.auto_awesome_outlined),
                label: Text(lightweight ? "Lightweight" : "Statement"),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(hint, style: theme.textTheme.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
          const SizedBox(height: 6),
          Text(
            "Applied: Finish $effectiveFinish • Budget $effectiveBudget",
            style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w800, color: cs.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

/// ---------------------------
/// Match mode tabs
/// ---------------------------
class _MatchTabs extends StatelessWidget {
  final MatchMode value;
  final ValueChanged<MatchMode> onChanged;

  const _MatchTabs({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    Widget item(MatchMode m, String label, String sub) {
      final active = value == m;
      return Expanded(
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => onChanged(m),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: active ? cs.primary.withOpacity(0.12) : Colors.white,
              border: Border.all(color: active ? cs.primary.withOpacity(0.45) : cs.outlineVariant.withOpacity(0.9)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 2),
                Text(sub, style: theme.textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
              ],
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        item(MatchMode.best, "Best Match", "Top-rated picks"),
        const SizedBox(width: 12),
        item(MatchMode.budget, "Budget Match", "Cheaper first"),
        const SizedBox(width: 12),
        item(MatchMode.upgrade, "Upgrade", "Higher value picks"),
      ],
    );
  }
}

/// ---------------------------
/// Step panel + selectable card
/// ---------------------------
class _StepPanel extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;
  const _StepPanel({required this.title, required this.subtitle, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: cs.surfaceContainerHighest,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 4),
          Text(subtitle, style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _SelectableProductCard extends StatelessWidget {
  final ProductDetail detail;
  final bool selected;
  final VoidCallback onSelect;

  const _SelectableProductCard({
    required this.detail,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Stack(
      children: [
        Positioned.fill(child: ProductCard(detail: detail, tall: true)),
        // ✅ Selection overlay (separate from ProductCard navigation)
        Positioned(
          right: 14,
          bottom: 14,
          child: FilledButton.tonalIcon(
            onPressed: onSelect,
            icon: Icon(selected ? Icons.check_circle_rounded : Icons.add_circle_outline),
            label: Text(selected ? "Selected" : "Add to set"),
          ),
        ),
        if (selected)
          Positioned(
            left: 12,
            top: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                color: cs.primary.withOpacity(0.16),
                border: Border.all(color: cs.primary.withOpacity(0.35)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check_circle_rounded, color: cs.primary, size: 18),
                  const SizedBox(width: 8),
                  const Text("Selected"),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// ---------------------------
/// Set preview tray
/// ---------------------------
class _SetPreviewCard extends StatelessWidget {
  final ProductDetail? necklace;
  final ProductDetail? earrings;
  final ProductDetail? bangles;
  final int total;
  final String finish;

  final VoidCallback onRemoveNecklace;
  final VoidCallback onRemoveEarrings;
  final VoidCallback onRemoveBangles;
  final VoidCallback onAddToBag;

  const _SetPreviewCard({
    required this.necklace,
    required this.earrings,
    required this.bangles,
    required this.total,
    required this.finish,
    required this.onRemoveNecklace,
    required this.onRemoveEarrings,
    required this.onRemoveBangles,
    required this.onAddToBag,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    Widget slot(String title, ProductDetail? p, VoidCallback onRemove) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: Colors.white,
          border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: cs.surfaceContainerHighest,
                border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
              ),
              clipBehavior: Clip.antiAlias,
              child: (p?.images.isNotEmpty ?? false)
                  ? Image.asset(p!.images.first, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.image_outlined))
                  : const Icon(Icons.image_outlined),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 2),
                Text(
                  p?.title ?? "Not selected",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: p == null ? cs.onSurfaceVariant : cs.onSurface,
                    fontWeight: p == null ? FontWeight.w600 : FontWeight.w800,
                  ),
                ),
              ]),
            ),
            if (p != null)
              IconButton(onPressed: onRemove, icon: const Icon(Icons.close_rounded), tooltip: "Remove"),
          ],
        ),
      );
    }

    final enabled = necklace != null && earrings != null && bangles != null;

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
          Text("Your Set", style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Text("Finish: $finish", style: theme.textTheme.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
          const SizedBox(height: 12),
          slot("Necklace", necklace, onRemoveNecklace),
          const SizedBox(height: 10),
          slot("Earrings", earrings, onRemoveEarrings),
          const SizedBox(height: 10),
          slot("Bangles / Add-on", bangles, onRemoveBangles),
          const SizedBox(height: 14),
          const Divider(),
          const SizedBox(height: 10),
          Row(
            children: [
              Text("Total", style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
              const Spacer(),
              Text("₹$total", style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: enabled ? onAddToBag : null,
              icon: const Icon(Icons.shopping_bag_outlined, size: 18),
              label: const Text("Add Set to Bag"),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Tip: Click a card to view product details. Use “Add to set” to build the combo.",
            style: theme.textTheme.labelMedium?.copyWith(color: cs.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

/// ---------------------------
/// Filtering + sorting (budget + mode)
/// ---------------------------
List<ProductDetail> _applyAllFiltersAndSort(
  List<ProductDetail> list, {
  required String budget,
  required MatchMode matchMode,
}) {
  final filtered = list.where((p) => _budgetAllows(p.price, budget)).toList();

  filtered.sort((a, b) {
    switch (matchMode) {
      case MatchMode.best:
        return b.rating.compareTo(a.rating);
      case MatchMode.budget:
        return a.price.compareTo(b.price);
      case MatchMode.upgrade:
        final sA = (a.price * 1.0) + (a.rating * 1000);
        final sB = (b.price * 1.0) + (b.rating * 1000);
        return sB.compareTo(sA);
    }
  });

  return filtered;
}

bool _budgetAllows(int price, String budget) {
  switch (budget) {
    case "Under ₹499":
      return price <= 499;
    case "₹500–₹999":
      return price >= 500 && price <= 999;
    case "₹1000–₹1999":
      return price >= 1000 && price <= 1999;
    case "₹2000+":
      return price >= 2000;
    default:
      return true; // ₹0–₹1999
  }
}
