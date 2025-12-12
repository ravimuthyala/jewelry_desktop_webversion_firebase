import 'package:flutter/material.dart';
import 'pages/widgets/product_card.dart';
import 'package:jewelry_desktop/data/catalog.dart'; // has demoProductDetailsNewArrivals()
// class ProductDetail
import 'pages/shop_new_page.dart';
import 'pages/build_a_set_page.dart';
import 'pages/category_page.dart';

import 'pages/jewelry/earrings_page.dart';
import 'pages/jewelry/necklace_page.dart';
import 'pages/jewelry/bangles_page.dart';
import 'pages/jewelry/kundan_page.dart';
import 'pages/jewelry/rings_page.dart';
import 'pages/jewelry/anklets_page.dart';

import 'pages/bridal_page.dart';
import 'pages/accessories_page.dart';
import 'pages/collections_page.dart';
import 'pages/widgets/page_shell.dart';

class WebHomePage extends StatelessWidget {
  const WebHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageShell(
      padding: EdgeInsets.zero, // home already uses internal padding
      child: Column(
        children: const [
          _HeroSection(),
          _CategorySection(),
          _FeaturedRow(),
          _BestsellersGrid(),
          _FestiveBanner(),
          _BuildASetSection(),
          _ReviewsStrip(),
        ],
      ),
    );
  }
}
/// --------------------
/// Hero section
/// --------------------
class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
      child: Container(
        height: 500,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(blurRadius: 30, offset: Offset(0, 16), color: Color(0x22000000)),
          ],
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              cs.surfaceContainerHighest,
              cs.surfaceContainerHighest.withOpacity(0.72),
              cs.surfaceContainerHighest.withOpacity(0.90),
            ],
          ),
          border: Border.all(color: cs.outlineVariant.withOpacity(0.4)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Row(
            children: [
              Expanded(
                flex: 7,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFFF6D88D), Color(0xFFE49CB3), Color(0xFFB8C7FF)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: Opacity(
                        opacity: 0.10,
                        child: CustomPaint(painter: _OrnamentPatternPainter()),
                      ),
                    ),
                    Positioned(
                      left: 20,
                      top: 20,
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: const [
                          _OfferChip(icon: Icons.local_shipping_outlined, label: "Ships in 24–48 hrs"),
                          _OfferChip(icon: Icons.verified_outlined, label: "Premium finish"),
                          _OfferChip(icon: Icons.currency_rupee, label: "Under ₹799 picks"),
                        ],
                      ),
                    ),
                    Center(
                      child: Container(
                        width: 520,
                        height: 360,
                        margin: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(26),
                          border: Border.all(color: Colors.white.withOpacity(0.35)),
                          boxShadow: const [
                            BoxShadow(blurRadius: 22, offset: Offset(0, 14), color: Color(0x22000000)),
                          ],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.asset("images/banner_jewelry.jpg", fit: BoxFit.cover),
                            Container(color: Colors.black.withOpacity(0.10)),
                          ],
                        ),
                      ),
                    ),
                    const Positioned(
                      bottom: 18,
                      left: 18,
                      right: 18,
                      child: _TrustRibbon(),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 5,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(22, 26, 26, 26),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Festive Drop ✨",
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: cs.primary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Artificial Indian Jewelry\nthat looks luxe.",
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w900,
                          height: 1.08,
                          letterSpacing: -0.6,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Kundan + pearls, oxidized staples, bridal sets & statement accessories — curated looks, ready to ship.",
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: cs.onSurfaceVariant,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: const [
                          _MiniStat(title: "4.8★", subtitle: "Avg rating"),
                          _MiniStat(title: "20K+", subtitle: "Happy customers"),
                          _MiniStat(title: "COD", subtitle: "Available"),
                        ],
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          FilledButton.icon(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const ShopNewPage()),
                            ),
                            icon: const Icon(Icons.shopping_bag_outlined),
                            label: const Text("Shop New"),
                          ),
                          const SizedBox(width: 12),
                          OutlinedButton.icon(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const BuildASetPage()),
                            ),
                            icon: const Icon(Icons.auto_awesome_outlined),
                            label: const Text("Build a Set"),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          color: cs.surface,
                          border: Border.all(color: cs.outlineVariant.withOpacity(0.5)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.local_offer_outlined),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                "Use code FESTIVE10 for 10% off on orders over ₹1499",
                                style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OfferChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _OfferChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: Colors.white.withOpacity(0.24),
        border: Border.all(color: Colors.white.withOpacity(0.32)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: cs.onSurface),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _TrustRibbon extends StatelessWidget {
  const _TrustRibbon();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white.withOpacity(0.22),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.verified_outlined, size: 18, color: cs.onSurface),
          const SizedBox(width: 8),
          Text(
            "Anti-tarnish plating • Lightweight • Skin-friendly",
            style: Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const Spacer(),
          const Icon(Icons.lock_outline, size: 18),
          const SizedBox(width: 6),
          Text(
            "Secure payments",
            style: Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String title;
  final String subtitle;
  const _MiniStat({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: cs.surface,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.5)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
          Text(subtitle, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: cs.onSurfaceVariant)),
        ],
      ),
    );
  }
}

/// --------------------
/// Category Section (NEW layout + Anklets + Accessories)
/// --------------------
class _CategorySection extends StatelessWidget {
  const _CategorySection();

  void _open(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  Widget _pageFor(String name) {
    switch (name) {
      case "Earrings":
        return const EarringsPage();
      case "Necklaces":
        return const NecklacePage();
      case "Bangles":
        return const BanglesPage();
      case "Kundan":
        return const KundanPage();
      case "Rings":
        return const RingsPage();
      case "Bridal Sets":
        return const BridalPage();
      case "Anklets":
        return const AnkletsPage();
      case "Accessories":
        return const AccessoriesPage();
      default:
        return const CategoryPage(title: "Category");
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

final tiles = const <_CatTileData>[
  _CatTileData(name: "Earrings", assetPath: "images/earrings.png"),
  _CatTileData(name: "Necklaces", assetPath: "images/necklace_1.png"),
  _CatTileData(name: "Bangles", assetPath: "images/bangles.jpg"),
  _CatTileData(name: "Kundan", assetPath: "images/kundan.png"),
  _CatTileData(name: "Rings", assetPath: "images/ring.png"),
  _CatTileData(name: "Anklets", assetPath: "images/anklets.png"),
  _CatTileData(name: "Accessories", assetPath: "images/accessories.png"),
  _CatTileData(name: "Bridal Sets", assetPath: "images/bridal_jewelry.png"),
];


    final m = tiles[0];
    final n = tiles[1];
    final b = tiles[2];
    final k = tiles[3];
    final r = tiles[4];
    final a = tiles[5];
    final acc = tiles[6];
    final br = tiles[7];

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(
            title: "Shop by Category",
            subtitle: "Everyday to wedding-ready — pick what you need.",
            actionText: "View all",
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const CategoryPage(title: "All Jewelry")),
            ),
          ),
          const SizedBox(height: 14),

          LayoutBuilder(
          builder: (context, c) {
            final maxW = c.maxWidth;

            // ✅ Responsive spacing (more airy)
            final gap = maxW >= 1200 ? 22.0 : (maxW >= 900 ? 18.0 : 14.0);

            // Responsive heights
            final heroH = maxW >= 1200 ? 400.0 : (maxW >= 900 ? 330.0 : 290.0);
            final rowH  = maxW >= 1200 ? 350.0 : (maxW >= 900 ? 280.0 : 250.0);

            return Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _CategoryTile(
                        data: m,
                        height: heroH,
                        onTap: () => _open(context, _pageFor(m.name)),
                      ),
                    ),
                    SizedBox(width: gap),
                    Expanded(
                      child: _CategoryTile(
                        data: n,
                        height: heroH,
                        onTap: () => _open(context, _pageFor(n.name)),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: gap),

                Row(
                  children: [
                    Expanded(
                      child: _CategoryTile(
                        data: b,
                        height: rowH,
                        onTap: () => _open(context, _pageFor(b.name)),
                      ),
                    ),
                    SizedBox(width: gap),
                    Expanded(
                      child: _CategoryTile(
                        data: k,
                        height: rowH,
                        onTap: () => _open(context, _pageFor(k.name)),
                      ),
                    ),
                    SizedBox(width: gap),
                    Expanded(
                      child: _CategoryTile(
                        data: r,
                        height: rowH,
                        onTap: () => _open(context, _pageFor(r.name)),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: gap),

                Row(
                  children: [
                    Expanded(
                      child: _CategoryTile(
                        data: a,
                        height: rowH,
                        onTap: () => _open(context, _pageFor(a.name)),
                      ),
                    ),
                    SizedBox(width: gap),
                    Expanded(
                      child: _CategoryTile(
                        data: acc,
                        height: rowH,
                        onTap: () => _open(context, _pageFor(acc.name)),
                      ),
                    ),
                    SizedBox(width: gap),
                    Expanded(
                      child: _CategoryTile(
                        data: br,
                        height: rowH,
                        onTap: () => _open(context, _pageFor(br.name)),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
          const SizedBox(height: 8),
          Text(
            "Tip: Replace sample images with your product photos for best conversion.",
            style: theme.textTheme.labelMedium?.copyWith(color: cs.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _CatTileData {
  final String name;
  final String assetPath;
  const _CatTileData({required this.name, required this.assetPath});
}


class _CategoryTile extends StatelessWidget {
  final _CatTileData data;
  final double height;
  final VoidCallback onTap;

  const _CategoryTile({
    required this.data,
    required this.height,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    // ✅ Reserve space for title + button so image looks clean
    final bottomBarHeight = height >= 400 ? 88.0 : 80.0;

    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: cs.surfaceContainerHighest,
          border: Border.all(color: cs.outlineVariant.withOpacity(0.55)),
          boxShadow: const [
            BoxShadow(blurRadius: 22, offset: Offset(0, 14), color: Color(0x22000000)),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            // Image
            Positioned.fill(
              child: Image.asset(
                data.assetPath,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: cs.surface,
                  child: const Center(child: Icon(Icons.image_outlined, size: 44)),
                ),
              ),
            ),


            // Gradient overlay
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.05),
                      Colors.black.withOpacity(0.25),
                      Colors.black.withOpacity(0.70),
                    ],
                  ),
                ),
              ),
            ),

            // Trending chip
            Positioned(
              left: 14,
              top: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  color: Colors.white.withOpacity(0.18),
                  border: Border.all(color: Colors.white.withOpacity(0.22)),
                ),
                child: Text(
                  "Trending",
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),

            // ✅ Bottom “Caption Bar” (fixed height so title always fits nicely)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: bottomBarHeight,
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.0),
                      Colors.black.withOpacity(0.40),
                      Colors.black.withOpacity(0.70),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        data.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    InkWell(
                      borderRadius: BorderRadius.circular(999),
                      onTap: onTap,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(999),
                          color: cs.primary.withOpacity(0.92),
                        ),
                        child: Text(
                          "Shop →",
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: cs.onPrimary,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


/// --------------------
/// Featured Row (RE-ADDED)
/// --------------------
class _FeaturedRow extends StatelessWidget {
  const _FeaturedRow();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    final details = demoProductDetailsNewArrivals(); // ✅ ProductDetail list

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 10, 24, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(
            title: "New Arrivals",
            subtitle: "Fresh drops that look premium without the premium price.",
            actionText: "Shop New",
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ShopNewPage()),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 440,
            child: Stack(
              children: [
                ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(left: 2, right: 2),
                  itemCount: details.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 14),
                  itemBuilder: (context, i) => SizedBox(
                    width: 290,
                    child: ProductCard(detail: details[i], tall: true), // ✅ navigates
                  ),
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
                          colors: [cs.surface.withOpacity(1.0), cs.surface.withOpacity(0.0)],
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
                          colors: [cs.surface.withOpacity(1.0), cs.surface.withOpacity(0.0)],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
/// --------------------
/// Bestsellers Grid (RE-ADDED)
/// --------------------
class _BestsellersGrid extends StatelessWidget {
  const _BestsellersGrid();

  @override
  Widget build(BuildContext context) {
    final details = demoProductDetails(); // ✅ ProductDetail list

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(
            title: "Best Sellers",
            subtitle: "Your most-loved picks—restocked often, sold out faster.",
            actionText: "See all",
            onTap: () {},
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, c) {
              final cols = c.maxWidth >= 1150 ? 4 : (c.maxWidth >= 900 ? 3 : 2);
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: details.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: cols,
                  crossAxisSpacing: 22,
                  mainAxisSpacing: 22,
                  mainAxisExtent: 520,
                ),
                itemBuilder: (context, i) => ProductCard(detail: details[i], tall: true), // ✅ navigates
              );
            },
          ),
        ],
      ),
    );
  }
}


/// --------------------
/// Festive Banner (RE-ADDED)
/// --------------------
class _FestiveBanner extends StatelessWidget {
  const _FestiveBanner();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    // Luxury neutrals + champagne gold
    const gold = Color(0xFFC6A15B);
    const ink = Color(0xFF121212);

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 8),
      child: Container(
        height: 500, // ✅ 2x-ish height
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          color: cs.surface,
          border: Border.all(color: cs.outlineVariant.withOpacity(0.55)),
          boxShadow: const [
            BoxShadow(blurRadius: 34, offset: Offset(0, 22), color: Color(0x14000000)),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: [
            // LEFT: Cinematic image (dominant)
            Expanded(
              flex: 7,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    "images/bridal_image.png", // ✅ replace with your banner image
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF1B1B1B), Color(0xFF3A2B22)],
                        ),
                      ),
                      child: const Center(child: Icon(Icons.image_outlined, size: 60, color: Colors.white)),
                    ),
                  ),

                  // soft vignette
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Colors.black.withOpacity(0.55),
                          Colors.black.withOpacity(0.18),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),

                  // small luxury label on image
                  Positioned(
                    left: 22,
                    top: 22,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        color: Colors.black.withOpacity(0.32),
                        border: Border.all(color: Colors.white.withOpacity(0.20)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: gold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Festive Collection",
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: Colors.white.withOpacity(0.95),
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // subtle bottom title hint (optional)
                  Positioned(
                    left: 22,
                    bottom: 18,
                    right: 22,
                    child: Text(
                      "Wedding-ready sets",
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: Colors.white.withOpacity(0.92),
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // GOLD DIVIDER
            Container(
              width: 1.5,
              height: double.infinity,
              color: gold.withOpacity(0.65),
            ),

            // RIGHT: Editorial luxury panel (minimal, elegant)
            Expanded(
              flex: 5,
              child: Container(
                color: const Color(0xFFFBF7F1), // ivory-champagne
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(26, 26, 26, 26),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Wedding & Festive Sets",
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.6,
                          color: ink,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Kundan, pearls & stones — curated to look like a premium photoshoot finish.",
                        style: theme.textTheme.titleMedium?.copyWith(
                          height: 1.45,
                          color: ink.withOpacity(0.74),
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 18),

                      // thin luxury rule
                      Container(
                        width: 110,
                        height: 2,
                        decoration: BoxDecoration(
                          color: gold.withOpacity(0.85),
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // minimalist “high-end” bullets
                      _LuxuryPoint(text: "Anti-tarnish finish"),
                      const SizedBox(height: 10),
                      _LuxuryPoint(text: "Lightweight for long wear"),
                      const SizedBox(height: 10),
                      _LuxuryPoint(text: "Ships in 24–48 hours"),

                      const Spacer(),

                      Row(
                        children: [
                          Expanded(
                            child: FilledButton(
                              style: FilledButton.styleFrom(
                                backgroundColor: ink,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(builder: (_) => const BridalPage()),
                                );
                              },
                              child: const Text("Shop Bridal"),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                foregroundColor: ink,
                                side: BorderSide(color: ink.withOpacity(0.18)),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(builder: (_) => const CollectionsPage()),
                                );
                              },
                              child: const Text("Explore Collections"),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // small luxury microcopy
                      Text(
                        "Limited festive drops • Restocked weekly",
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: ink.withOpacity(0.55),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LuxuryPoint extends StatelessWidget {
  final String text;
  const _LuxuryPoint({required this.text});

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFC6A15B);
    final theme = Theme.of(context);
    return Row(
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: const BoxDecoration(color: gold, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: const Color(0xFF121212),
              letterSpacing: 0.1,
            ),
          ),
        ),
      ],
    );
  }
}


/// --------------------
/// Build-a-Set section
/// --------------------
class _BuildASetSection extends StatelessWidget {
  const _BuildASetSection();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 8),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          color: cs.surfaceContainerHighest,
          border: Border.all(color: cs.outlineVariant.withOpacity(0.45)),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Build a Set in 60 seconds",
                      style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  Text(
                    "Pick a necklace → matching earrings → bangles. We'll suggest combos that look like a designer set.",
                    style: theme.textTheme.bodyLarge?.copyWith(color: cs.onSurfaceVariant),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: const [
                      _StepChip(n: "1", label: "Choose a base"),
                      _StepChip(n: "2", label: "Match the finish"),
                      _StepChip(n: "3", label: "Complete the look"),
                    ],
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const BuildASetPage()),
                    ),
                    icon: const Icon(Icons.auto_awesome_outlined),
                    label: const Text("Start Builder"),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              flex: 4,
              child: Container(
                height: 220,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  color: cs.surface,
                  border: Border.all(color: cs.outlineVariant.withOpacity(0.5)),
                ),
                child: const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.grid_view_rounded, size: 52),
                      SizedBox(height: 8),
                      Text("Set-builder preview"),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _StepChip extends StatelessWidget {
  final String n;
  final String label;
  const _StepChip({required this.n, required this.label});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: cs.surface,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 10,
            backgroundColor: cs.primary,
            child: Text(
              n,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: cs.onPrimary,
                    fontWeight: FontWeight.w900,
                  ),
            ),
          ),
          const SizedBox(width: 8),
          Text(label, style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

/// --------------------
/// Reviews strip
/// --------------------
class _ReviewsStrip extends StatelessWidget {
  const _ReviewsStrip();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final reviews = const [
      ("Ananya", "“Looks like real gold in pictures. Super light!”", 5),
      ("Meera", "“Fast delivery & the kundan set is stunning.”", 5),
      ("Ritika", "“Got compliments at my cousin’s wedding 😍”", 5),
      ("Sneha", "“Great value. Finish is premium.”", 4),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          color: cs.surfaceContainerHighest,
          border: Border.all(color: cs.outlineVariant.withOpacity(0.45)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("What customers say", style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
            const SizedBox(height: 12),
            SizedBox(
              height: 120,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: reviews.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, i) {
                  final r = reviews[i];
                  return SizedBox(
                    width: 320,
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        color: cs.surface,
                        border: Border.all(color: cs.outlineVariant.withOpacity(0.5)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 14,
                                backgroundColor: cs.primaryContainer,
                                child: Text(
                                  r.$1.substring(0, 1),
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    fontWeight: FontWeight.w900,
                                    color: cs.onPrimaryContainer,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Text(r.$1, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
                              const Spacer(),
                              _Stars(count: r.$3),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(r.$2, style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stars extends StatelessWidget {
  final int count;
  const _Stars({required this.count});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        5,
        (i) => Icon(
          i < count ? Icons.star_rounded : Icons.star_border_rounded,
          size: 18,
          color: i < count ? cs.primary : cs.onSurfaceVariant.withOpacity(0.5),
        ),
      ),
    );
  }
}

/// --------------------
/// Shared header
/// --------------------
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
              const SizedBox(height: 4),
              Text(subtitle, style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
            ],
          ),
        ),
        TextButton.icon(
          onPressed: onTap,
          icon: const Icon(Icons.arrow_forward_rounded, size: 18),
          label: Text(actionText),
        )
      ],
    );
  }
}

/// --------------------
/// Product card + data
/// --------------------
class Product {
  final String title;
  final String subtitle;
  final int price;
  final int mrp;
  final String badge;
  final double rating;

  const Product({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.mrp,
    required this.badge,
    required this.rating,
  });
}




int productGridColumns(double maxWidth) {
  // bigger tiles (you can tweak)
  if (maxWidth >= 1200) return 3;
  if (maxWidth >= 900) return 2;
  return 1;
}

double productGridAspectRatio(double maxWidth) {
  // safer/taller so content fits
  if (maxWidth >= 1200) return 0.82;
  if (maxWidth >= 900) return 0.78;
  return 0.92;
}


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
        color: cs.primaryContainer.withOpacity(0.95),
        border: Border.all(color: cs.primary.withOpacity(0.15)),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w900,
              color: cs.onPrimaryContainer,
            ),
      ),
    );
  }
}

class _RatingPill extends StatelessWidget {
  final double rating;
  const _RatingPill({required this.rating});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: cs.surface,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, size: 16, color: cs.primary),
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}

/// --------------------
/// Demo data
/// --------------------
List<Product> demoProducts() => const [
      Product(
        title: "Kundan Pearl Choker Set",
        subtitle: "Necklace + Earrings • Festive",
        price: 1299,
        mrp: 1999,
        badge: "Bestseller",
        rating: 4.8,
      ),
      Product(
        title: "Oxidized Jhumka Earrings",
        subtitle: "Lightweight • Daily wear",
        price: 399,
        mrp: 799,
        badge: "Under ₹499",
        rating: 4.7,
      ),
      Product(
        title: "American Diamond Studs",
        subtitle: "Sparkle finish • Party",
        price: 499,
        mrp: 999,
        badge: "New",
        rating: 4.6,
      ),
      Product(
        title: "Bridal Multilayer Haram",
        subtitle: "Statement • Wedding",
        price: 1899,
        mrp: 2999,
        badge: "Bridal",
        rating: 4.9,
      ),
      Product(
        title: "Pearl Drop Earrings",
        subtitle: "Classy • Minimal",
        price: 349,
        mrp: 699,
        badge: "Trending",
        rating: 4.5,
      ),
      Product(
        title: "Gold Plated Bangles (Set)",
        subtitle: "2/4/6 pcs • Festive",
        price: 799,
        mrp: 1499,
        badge: "Hot",
        rating: 4.6,
      ),
      Product(
        title: "Maang Tikka Stonework",
        subtitle: "Bridal accessory",
        price: 299,
        mrp: 599,
        badge: "Under ₹399",
        rating: 4.4,
      ),
      Product(
        title: "Polki Inspired Necklace",
        subtitle: "Premium look • Party",
        price: 999,
        mrp: 1699,
        badge: "New Drop",
        rating: 4.7,
      ),
    ];
List<Product> demoSaleProducts() => demoProducts();
List<Product> demoAccessoriesProducts() => demoNewArrivals();
List<Product> demoBridalProducts() => demoProducts();

List<Product> demoNewArrivals() => const [
      Product(
        title: "Pearl Kundan Studs",
        subtitle: "Everyday • Lightweight",
        price: 349,
        mrp: 799,
        badge: "New",
        rating: 4.6,
      ),
      Product(
        title: "Rose Gold AD Hoops",
        subtitle: "Party • Shine finish",
        price: 599,
        mrp: 1199,
        badge: "New Drop",
        rating: 4.7,
      ),
      Product(
        title: "Minimal Pearl Pendant",
        subtitle: "Office • Elegant",
        price: 499,
        mrp: 999,
        badge: "Just In",
        rating: 4.5,
      ),
      Product(
        title: "Temple Earrings (Mini)",
        subtitle: "Traditional • Daily",
        price: 449,
        mrp: 899,
        badge: "New",
        rating: 4.6,
      ),
      Product(
        title: "Polki Inspired Choker",
        subtitle: "Festive • Premium look",
        price: 1099,
        mrp: 1899,
        badge: "Trending",
        rating: 4.7,
      ),
      Product(
        title: "Gold Finish Bangles (Set)",
        subtitle: "2/4 pcs • Festive",
        price: 699,
        mrp: 1499,
        badge: "New",
        rating: 4.5,
      ),
      Product(
        title: "Stonework Maang Tikka",
        subtitle: "Bridal • Photo-ready",
        price: 399,
        mrp: 799,
        badge: "New",
        rating: 4.4,
      ),
      Product(
        title: "Oxidized Layer Chain",
        subtitle: "Boho • Statement",
        price: 549,
        mrp: 1099,
        badge: "New Drop",
        rating: 4.6,
      ),
    ];

/// --------------------
/// Ornament background pattern
/// --------------------
class _OrnamentPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = Colors.black.withOpacity(0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    const step = 42.0;
    for (double y = 0; y < size.height + step; y += step) {
      for (double x = 0; x < size.width + step; x += step) {
        final r = Rect.fromCenter(center: Offset(x, y), width: 34, height: 34);
        canvas.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(10)), p);
        canvas.drawCircle(Offset(x, y), 3, p);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


