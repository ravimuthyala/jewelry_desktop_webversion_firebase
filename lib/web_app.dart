import 'dart:math';
import 'package:flutter/material.dart';

import 'pages/shop_new_page.dart';
import 'pages/build_a_set_page.dart';
import 'pages/category_page.dart';

import 'pages/jewelry/earrings_page.dart';
import 'pages/jewelry/necklace_page.dart';
import 'pages/jewelry/bangles_page.dart';
import 'pages/jewelry/kundan_page.dart';
import 'pages/jewelry/oxidized_page.dart';
import 'pages/jewelry/rings_page.dart';
import 'pages/jewelry/anklets_page.dart';

import 'pages/bridal_page.dart';
import 'pages/accessories_page.dart';
import 'pages/collections_page.dart';
import 'pages/customization_page.dart';
import 'pages/auth/login_page.dart';
import 'pages/auth/register_page.dart';

class WebHomePage extends StatelessWidget {
  const WebHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: Column(
        children: [
          const DesktopHeader(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: const [
                  _HeroSection(),
                  _CategorySection(),
                  _FeaturedRow(),
                  _BestsellersGrid(),
                  _FestiveBanner(),
                  _BuildASetSection(),
                  _ReviewsStrip(),
                  DesktopFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// --------------------
/// Desktop Header (menu centered)
/// --------------------
class DesktopHeader extends StatelessWidget {
  const DesktopHeader({super.key});

  void _goHome(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const WebHomePage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      elevation: 2,
      child: Column(
        children: [
          // Utility bar
          Container(
            height: 34,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            color: Colors.white,
            child: Row(
              children: [
                Text(
                  "Free shipping over ₹999 • Easy returns • COD available",
                  style: theme.textTheme.labelMedium,
                ),
                const Spacer(),
                TextButton(onPressed: () {}, child: const Text("Track Order")),
                TextButton(onPressed: () {}, child: const Text("Support")),
                const SizedBox(width: 8),
                FilledButton.tonal(
                  onPressed: () {},
                  child: const Text("WhatsApp"),
                ),
              ],
            ),
          ),

          // Main header (2 rows)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: LayoutBuilder(
              builder: (context, c) {
                final rightWidth = c.maxWidth < 900 ? c.maxWidth : 540.0;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Row 1: Logo left + search/icons right
                    Row(
                      children: [
                        InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () => _goHome(context),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFFF5D48A), Color(0xFFE39AAE)],
                                  ),
                                ),
                                child: const Icon(Icons.auto_awesome, size: 20),
                              ),
                              const SizedBox(width: 10),
                              Text(
                                "Luxe & Gleam",
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -0.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        SizedBox(
                          width: rightWidth,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              SizedBox(
                                width: c.maxWidth < 900 ? 260 : 360,
                                child: TextField(
                                  decoration: InputDecoration(
                                    hintText: "Search earrings, kundan, bangles...",
                                    prefixIcon: const Icon(Icons.search),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    isDense: true,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(Icons.favorite_border),
                              ),
                              const _AuthMenuButton(),

                              Stack(
                                children: [
                                  IconButton(
                                    onPressed: () {},
                                    icon: const Icon(Icons.shopping_bag_outlined),
                                  ),
                                  Positioned(
                                    right: 8,
                                    top: 8,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: theme.colorScheme.primary,
                                        borderRadius: BorderRadius.circular(999),
                                      ),
                                      child: Text(
                                        "2",
                                        style: theme.textTheme.labelSmall?.copyWith(
                                          color: theme.colorScheme.onPrimary,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // Row 2: Menu centered full width
                    Center(
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 10,
                        runSpacing: 8,
                        children: [
                          TextButton(onPressed: () => _goHome(context), child: const Text("Home")),
                          TextButton(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const NecklacePage()),
                            ),
                            child: const Text("Necklace"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const EarringsPage()),
                            ),
                            child: const Text("Earrings"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const RingsPage()),
                            ),
                            child: const Text("Rings"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const KundanPage()),
                            ),
                            child: const Text("Kundan"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const OxidizedPage()),
                            ),
                            child: const Text("Oxidized"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const AnkletsPage()),
                            ),
                            child: const Text("Anklets"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const BanglesPage()),
                            ),
                            child: const Text("Bangles"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const BridalPage()),
                            ),
                            child: const Text("Bridal"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const CollectionsPage()),
                            ),
                            child: const Text("Collection"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const AccessoriesPage()),
                            ),
                            child: const Text("Accessories"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const BuildASetPage()),
                            ),
                            child: const Text("Build a Set"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const CustomizationPage()),
                            ),
                            child: const Text("Customization"),
                          ),
                          // If you want Sale in nav:
                          // TextButton(
                          //   onPressed: () => Navigator.of(context).push(
                          //     MaterialPageRoute(builder: (_) => const SalePage()),
                          //   ),
                          //   child: const Text("Sale"),
                          // ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
 class _AuthMenuButton extends StatelessWidget {
  const _AuthMenuButton();

  Future<void> _open(BuildContext context, Offset topLeft, Size size) async {
    final overlay = Overlay.of(context).context.findRenderObject() as RenderBox;

    await showMenu(
      context: context,
      position: RelativeRect.fromLTRB(
        topLeft.dx,
        topLeft.dy + size.height + 8,
        overlay.size.width - (topLeft.dx + size.width),
        0,
      ),
      color: Colors.transparent,
      elevation: 0,
      items: [
        PopupMenuItem(
          enabled: false,
          padding: EdgeInsets.zero,
          child: _AuthMenuCard(
            onLogin: () {
              Navigator.pop(context); // close dropdown
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const LoginPage()));
            },
            onRegister: () {
              Navigator.pop(context); // close dropdown
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RegisterPage()));
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (ctx) => IconButton(
        tooltip: "Login / Register",
        icon: const Icon(Icons.person_outline),
        onPressed: () {
          final box = ctx.findRenderObject() as RenderBox;
          final overlay = Overlay.of(ctx).context.findRenderObject() as RenderBox;
          final topLeft = box.localToGlobal(Offset.zero, ancestor: overlay);
          _open(ctx, topLeft, box.size);
        },
      ),
    );
  }
}

class _AuthMenuCard extends StatelessWidget {
  final VoidCallback onLogin;
  final VoidCallback onRegister;

  const _AuthMenuCard({required this.onLogin, required this.onRegister});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Material(
      color: Colors.transparent,
      child: Container(
        width: 340,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: cs.surface,
          border: Border.all(color: cs.outlineVariant.withOpacity(0.65)),
          boxShadow: const [
            BoxShadow(blurRadius: 24, offset: Offset(0, 14), color: Color(0x22000000)),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Account", style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: cs.surfaceContainerHighest,
                border: Border.all(color: cs.outlineVariant.withOpacity(0.55)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.person_add_alt_1_outlined),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "New user",
                      style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900),
                    ),
                  ),
                  FilledButton.tonal(
                    onPressed: onRegister,
                    child: const Text("Register"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: cs.surfaceContainerHighest,
                border: Border.all(color: cs.outlineVariant.withOpacity(0.55)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.login_rounded),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Existing user",
                      style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900),
                    ),
                  ),
                  FilledButton(
                    onPressed: onLogin,
                    child: const Text("Login"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),
            Text(
              "Tip: Use Google/Facebook/PayPal for faster checkout.",
              style: theme.textTheme.labelMedium?.copyWith(color: cs.onSurfaceVariant),
            ),
          ],
        ),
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
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final products = demoNewArrivals();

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
                  itemCount: products.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 14),
                  itemBuilder: (context, i) {
                    return SizedBox(
                      width: 290,
                      child: ProductCard(product: products[i], tall: true),
                    );
                  },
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
    final products = demoProducts();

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
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: cols,
                  crossAxisSpacing: 22,
                  mainAxisSpacing: 22,
                  mainAxisExtent: 520, // ✅ increase if you want bigger tiles
                ),

                itemBuilder: (context, i) => ProductCard(product: products[i], tall: true),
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

class ProductCard extends StatelessWidget {
  final Product product;
  final bool tall;
  const ProductCard({super.key, required this.product, this.tall = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final discount = max(0, (100 - (product.price / product.mrp * 100)).round());

    return InkWell(
      borderRadius: BorderRadius.circular(26),
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          color: cs.surfaceContainerHighest,
          border: Border.all(color: cs.outlineVariant.withOpacity(0.45)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: tall ? 1.20 : 1.35,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Container(
                        margin: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          color: cs.surface,
                          border: Border.all(color: cs.outlineVariant.withOpacity(0.5)),
                        ),
                        child: const Center(child: Icon(Icons.image_outlined, size: 46)),
                      ),
                    ),
                    Positioned(top: 14, left: 14, child: _Badge(text: product.badge)),
                    Positioned(
                      top: 10,
                      right: 10,
                      child: IconButton.filledTonal(
                        onPressed: () {},
                        icon: const Icon(Icons.favorite_border),
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Text(
                      product.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text(
                          "₹${product.price}",
                          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          "₹${product.mrp}",
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: cs.onSurfaceVariant,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          "$discount% OFF",
                          style: theme.textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w900,
                            color: cs.primary,
                          ),
                        ),
                        const Spacer(),
                        _RatingPill(rating: product.rating),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: FilledButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.shopping_bag_outlined, size: 18),
                        label: const Text("Add to Bag"),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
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

/// --------------------
/// Desktop Footer
/// --------------------
class DesktopFooter extends StatelessWidget {
  const DesktopFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(top: 24),
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
      color: theme.colorScheme.surfaceContainerHighest,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 18,
            runSpacing: 10,
            children: const [
              _TrustChip(icon: Icons.verified_outlined, label: "Quality promise"),
              _TrustChip(icon: Icons.local_shipping_outlined, label: "Fast shipping"),
              _TrustChip(icon: Icons.cached_rounded, label: "Easy returns"),
              _TrustChip(icon: Icons.lock_outline, label: "Secure payments"),
            ],
          ),
          const SizedBox(height: 18),
          const Divider(),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, c) {
              final isNarrow = c.maxWidth < 900;
              return Wrap(
                spacing: 48,
                runSpacing: 22,
                children: [
                  _FooterCol(
                    title: "Shop",
                    items: const ["Earrings", "Necklaces", "Bangles", "Rings", "Anklets", "Bridal", "Sale"],
                  ),
                  _FooterCol(title: "Help", items: const ["Shipping", "Returns", "Size Guide", "Track Order", "Contact"]),
                  _FooterCol(title: "Company", items: const ["About", "Craftsmanship", "Store Locator", "Careers", "Press"]),
                  SizedBox(
                    width: isNarrow ? c.maxWidth : 320,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Newsletter", style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: "Email address",
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                                  isDense: true,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            FilledButton(onPressed: () {}, child: const Text("Join")),
                          ],
                        ),
                        const SizedBox(height: 10),
                        FilledButton.tonal(onPressed: () {}, child: const Text("WhatsApp Support")),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 18),
          const Divider(),
          const SizedBox(height: 10),
          Row(
            children: [
              Text("© ${DateTime.now().year} Luxe & Gleam Jewels"),
              const Spacer(),
              TextButton(onPressed: () {}, child: const Text("Privacy")),
              TextButton(onPressed: () {}, child: const Text("Terms")),
              TextButton(onPressed: () {}, child: const Text("Refunds")),
              TextButton(onPressed: () {}, child: const Text("Cookies")),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrustChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _TrustChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(avatar: Icon(icon, size: 18), label: Text(label));
  }
}

class _FooterCol extends StatelessWidget {
  final String title;
  final List<String> items;
  const _FooterCol({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: 200,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          for (final it in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: InkWell(onTap: () {}, child: Text(it)),
            ),
        ],
      ),
    );
  }
}
