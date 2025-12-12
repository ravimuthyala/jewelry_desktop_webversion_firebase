import 'package:flutter/material.dart';

import 'package:jewelry_desktop/pages/widgets/site_chrome.dart';
import 'package:jewelry_desktop/pages/build_a_set_page.dart';
import 'package:jewelry_desktop/pages/product_details_page.dart';
import 'widgets/product_card.dart';
import 'package:jewelry_desktop/models/product_detail.dart';
import 'package:jewelry_desktop/data/catalog.dart'; // ✅ demoProductDetails()

class CollectionsPage extends StatefulWidget {
  const CollectionsPage({super.key});

  @override
  State<CollectionsPage> createState() => _CollectionsPageState();
}

class _CollectionsPageState extends State<CollectionsPage> {
  final moods = const ["Festive", "Workwear", "Bridal", "Daily", "Boho"];
  String selectedMood = "Festive";

  void _openPdp(ProductDetail detail) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ProductDetailsPage(product: detail)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final collections = _demoCollections();

    // ✅ Use details so Add-to-bag + card click navigates to PDP everywhere.
    final allDetails = demoProductDetails();

    // Simple mood filter for collection cards
    final filteredCollections = collections.where((c) => c.moods.contains(selectedMood)).toList();

    // "Trending in collections" = pick some items from your details list
    final trending = allDetails.take(10).toList(); // tweak selection later if needed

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
                    Text(
                      "Collections",
                      style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Curated looks for occasions, moods, and finishes — pick a vibe and shop the set.",
                      style: theme.textTheme.bodyLarge?.copyWith(color: cs.onSurfaceVariant),
                    ),
                    const SizedBox(height: 16),

                    _FeaturedCollectionBanner(
                      title: "Festive Glam",
                      subtitle: "Kundan + pearls with premium finish — wedding & party ready.",
                      asset: "assets/images/collection_festive.jpg",
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Open Festive Glam collection")),
                        );
                      },
                    ),

                    const SizedBox(height: 16),

                    _MoodTabs(
                      moods: moods,
                      selected: selectedMood,
                      onSelect: (m) => setState(() => selectedMood = m),
                    ),

                    const SizedBox(height: 14),

                    LayoutBuilder(
                      builder: (context, c) {
                        final cols = c.maxWidth >= 1180 ? 3 : (c.maxWidth >= 860 ? 2 : 1);
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: filteredCollections.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: cols,
                            crossAxisSpacing: 14,
                            mainAxisSpacing: 14,
                            childAspectRatio: 2.35,
                          ),
                          itemBuilder: (_, i) => _CollectionWideCard(
                            data: filteredCollections[i],
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Open ${filteredCollections[i].title}")),
                              );
                            },
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 18),

                    _SectionHeader(
                      title: "Trending in Collections",
                      subtitle: "Best picks across moods — restocked often.",
                      actionText: "View all",
                      onTap: () {},
                    ),
                    const SizedBox(height: 12),

                    SizedBox(
                      height: 440, // ✅ same vibe as home "New Arrivals" tall cards
                      child: _HorizontalFadeList(
                        itemCount: trending.length,
                        itemBuilder: (context, i) => SizedBox(
                          width: 300,
                          child: ProductCard(
                            detail: trending[i],
                            tall: true,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    _BuildYourLookCta(
                      onBuild: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const BuildASetPage()),
                        );
                      },
                    ),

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
}

/// ---------------------------
/// Featured Banner
/// ---------------------------
class _FeaturedCollectionBanner extends StatelessWidget {
  final String title;
  final String subtitle;
  final String asset;
  final VoidCallback onTap;

  const _FeaturedCollectionBanner({
    required this.title,
    required this.subtitle,
    required this.asset,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(26),
      onTap: onTap,
      child: Container(
        height: 240,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          color: cs.surfaceContainerHighest,
          border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _Badge(text: "Featured"),
                    const SizedBox(height: 10),
                    Text(
                      title,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodyLarge?.copyWith(color: cs.onSurfaceVariant, height: 1.3),
                    ),
                    const Spacer(),
                    FilledButton.icon(
                      onPressed: onTap,
                      icon: const Icon(Icons.arrow_forward_rounded),
                      label: const Text("Explore Collection"),
                    )
                  ],
                ),
              ),
            ),
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(26),
                bottomRight: Radius.circular(26),
              ),
              child: SizedBox(
                width: 460,
                height: double.infinity,
                child: Image.asset(
                  asset,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.image_outlined, size: 54)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ---------------------------
/// Mood Tabs
/// ---------------------------
class _MoodTabs extends StatelessWidget {
  final List<String> moods;
  final String selected;
  final ValueChanged<String> onSelect;

  const _MoodTabs({required this.moods, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final m in moods)
          InkWell(
            borderRadius: BorderRadius.circular(999),
            onTap: () => onSelect(m),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                color: m == selected ? cs.primary.withOpacity(0.14) : Colors.white,
                border: Border.all(
                  color: m == selected ? cs.primary.withOpacity(0.50) : cs.outlineVariant.withOpacity(0.9),
                ),
              ),
              child: Text(
                m,
                style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900),
              ),
            ),
          ),
      ],
    );
  }
}

/// ---------------------------
/// Collection Card (wide)
/// ---------------------------
class _CollectionWideCard extends StatelessWidget {
  final _Collection data;
  final VoidCallback onTap;

  const _CollectionWideCard({required this.data, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: cs.surfaceContainerHighest,
          border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                bottomLeft: Radius.circular(24),
              ),
              child: SizedBox(
                width: 200,
                height: double.infinity,
                child: Image.asset(
                  data.asset,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.image_outlined, size: 44)),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            data.title,
                            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 10),
                        _Badge(text: data.badge),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      data.subtitle,
                      style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant, height: 1.25),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: data.tags.take(3).map((t) => _TagPill(text: t)).toList(),
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 14),
              child: Icon(Icons.chevron_right_rounded),
            )
          ],
        ),
      ),
    );
  }
}

/// ---------------------------
/// Trending Slider with fade edges (no packages)
/// ---------------------------
class _HorizontalFadeList extends StatelessWidget {
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  const _HorizontalFadeList({required this.itemCount, required this.itemBuilder});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Stack(
      children: [
        ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: itemCount,
          separatorBuilder: (_, __) => const SizedBox(width: 12),
          itemBuilder: itemBuilder,
        ),
        Positioned(
          left: 0,
          top: 0,
          bottom: 0,
          child: IgnorePointer(
            child: Container(
              width: 28,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [cs.surface, cs.surface.withOpacity(0)],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          right: 0,
          top: 0,
          bottom: 0,
          child: IgnorePointer(
            child: Container(
              width: 28,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                  colors: [cs.surface, cs.surface.withOpacity(0)],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// ---------------------------
/// CTA: Build Your Look
/// ---------------------------
class _BuildYourLookCta extends StatelessWidget {
  final VoidCallback onBuild;
  const _BuildYourLookCta({required this.onBuild});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          colors: [Color(0xFFFFF3D6), Color(0xFFFFE7EC), Color(0xFFF1F5FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("Build Your Look", style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              Text(
                "Pick a necklace → match earrings → add bangles. We’ll suggest combos that look like a designer set.",
                style: theme.textTheme.bodyLarge?.copyWith(color: cs.onSurfaceVariant, height: 1.3),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: const [
                  _TagPill(text: "Finish match"),
                  _TagPill(text: "Fast checkout"),
                  _TagPill(text: "Budget friendly"),
                ],
              ),
              const SizedBox(height: 14),
              FilledButton.icon(
                onPressed: onBuild,
                icon: const Icon(Icons.auto_awesome_outlined),
                label: const Text("Build a Set"),
              )
            ]),
          ),
          const SizedBox(width: 16),
          Container(
            width: 420,
            height: 170,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              color: Colors.white,
              border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
            ),
            child: const Center(child: Icon(Icons.grid_view_rounded, size: 54)),
          )
        ],
      ),
    );
  }
}

/// ---------------------------
/// Shared small widgets
/// ---------------------------
class _Badge extends StatelessWidget {
  final String text;
  const _Badge({required this.text});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: cs.primary.withOpacity(0.12),
        border: Border.all(color: cs.primary.withOpacity(0.25)),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w900, color: cs.primary),
      ),
    );
  }
}

class _TagPill extends StatelessWidget {
  final String text;
  const _TagPill({required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: Colors.white,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Text(text, style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w800)),
    );
  }
}

/// ---------------------------
/// Section header
/// ---------------------------
class _SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final String actionText;
  final VoidCallback onTap;

  const _SectionHeader({
    required this.title,
    required this.subtitle,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Row(
      children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
            const SizedBox(height: 4),
            Text(subtitle, style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
          ]),
        ),
        TextButton.icon(
          onPressed: onTap,
          icon: const Icon(Icons.arrow_forward_rounded, size: 18),
          label: Text(actionText),
        ),
      ],
    );
  }
}

/// ---------------------------
/// Demo collections data
/// ---------------------------
class _Collection {
  final String title;
  final String subtitle;
  final String asset;
  final String badge;
  final List<String> tags;
  final List<String> moods;

  const _Collection({
    required this.title,
    required this.subtitle,
    required this.asset,
    required this.badge,
    required this.tags,
    required this.moods,
  });
}

List<_Collection> _demoCollections() => const [
      _Collection(
        title: "Festive Glam",
        subtitle: "Kundan + pearls with premium finish — photo-ready and lightweight.",
        asset: "assets/images/collection_festive.jpg",
        badge: "Bestseller",
        tags: ["Kundan", "Pearls", "Wedding-ready"],
        moods: ["Festive", "Bridal"],
      ),
      _Collection(
        title: "Workwear Shine",
        subtitle: "Minimal AD + pearls that look elegant for office and meetings.",
        asset: "assets/images/collection_workwear.jpg",
        badge: "New",
        tags: ["Minimal", "AD", "Lightweight"],
        moods: ["Workwear", "Daily"],
      ),
      _Collection(
        title: "Bridal Luxe",
        subtitle: "Statement harams, chokers and matching earrings for weddings.",
        asset: "assets/images/collection_bridal.jpg",
        badge: "Premium",
        tags: ["Bridal", "Statement", "Sets"],
        moods: ["Bridal", "Festive"],
      ),
      _Collection(
        title: "Daily Minimal",
        subtitle: "Everyday essentials that go with kurtis, sarees and western wear.",
        asset: "assets/images/collection_daily.jpg",
        badge: "Top Rated",
        tags: ["Daily", "Simple", "Comfort"],
        moods: ["Daily", "Workwear"],
      ),
      _Collection(
        title: "Oxidized Boho",
        subtitle: "Indo-western oxidized staples — bold and trendy.",
        asset: "assets/images/collection_oxidized.jpg",
        badge: "Trending",
        tags: ["Oxidized", "Boho", "Indo-western"],
        moods: ["Boho", "Daily"],
      ),
      _Collection(
        title: "Gifting Picks",
        subtitle: "Bestsellers under ₹999 — perfect for birthdays and festivals.",
        asset: "assets/images/collection_gifting.jpg",
        badge: "Under ₹999",
        tags: ["Gifting", "Budget", "Popular"],
        moods: ["Festive", "Daily"],
      ),
    ];
