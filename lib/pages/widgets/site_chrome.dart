import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import 'package:jewelry_desktop/web_app.dart';

import 'package:jewelry_desktop/pages/cart_page.dart';
import 'package:jewelry_desktop/pages/wishlist_page.dart';

import 'package:jewelry_desktop/pages/widgets/account_menu.dart';
import 'package:jewelry_desktop/pages/auth/login_page.dart';
import 'package:jewelry_desktop/pages/auth/register_page.dart';

import 'package:jewelry_desktop/pages/build_a_set_page.dart';
import 'package:jewelry_desktop/pages/collections_page.dart';
import 'package:jewelry_desktop/pages/accessories_page.dart';
import 'package:jewelry_desktop/pages/bridal_page.dart';

import 'package:jewelry_desktop/pages/jewelry/necklace_page.dart';
import 'package:jewelry_desktop/pages/jewelry/earrings_page.dart';
import 'package:jewelry_desktop/pages/jewelry/bangles_page.dart';
import 'package:jewelry_desktop/pages/jewelry/kundan_page.dart';
import 'package:jewelry_desktop/pages/jewelry/anklets_page.dart';

import 'package:jewelry_desktop/state/cart_store.dart';
import 'package:jewelry_desktop/state/wishlist_store.dart';


// If you already have a Customization page, import it and use it below.
// import 'package:jewelry_desktop/pages/customization_page.dart';

class SiteHeader extends StatelessWidget {
  const SiteHeader({super.key});

  void _goHome(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const WebHomePage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
  final cartCount = context.watch<CartStore>().totalItems;
  final wishCount = context.watch<WishlistStore>().ids.length;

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
                    const Spacer(),
                    IconButton(
                      tooltip: "Notifications",
                      icon: const Icon(Icons.notifications_none_outlined),
                      onPressed: () {
                        // TODO: open notifications panel / page
                      },
                    ),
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

          // Main header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: LayoutBuilder(
              builder: (context, c) {
                final rightWidth = c.maxWidth < 900 ? c.maxWidth : 640.0;

                return Row(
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
                            width: c.maxWidth < 900 ? 240 : 340,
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
                          const SizedBox(width: 10),

                            Stack(
                              children: [
                                IconButton(
                                  tooltip: "Wishlist",
                                  icon: const Icon(Icons.favorite_border),
                                  onPressed: () {
                                    Navigator.of(context, rootNavigator: true).push(
                                      MaterialPageRoute(builder: (_) => const WishlistPage()),
                                    );
                                  },
                                ),
                                if (wishCount > 0)
                                  Positioned(
                                    right: 6,
                                    top: 6,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: theme.colorScheme.primary,
                                        borderRadius: BorderRadius.circular(999),
                                      ),
                                      child: Text(
                                        "$wishCount",
                                        style: theme.textTheme.labelSmall?.copyWith(
                                          color: theme.colorScheme.onPrimary,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          // Person icon + username
                          const _HeaderAccountSlot(),

                          const SizedBox(width: 6),
                          Stack(
                            children: [
                              IconButton(
                                tooltip: "Cart",
                                onPressed: () {
                                  Navigator.of(context, rootNavigator: true).push(
                                    MaterialPageRoute(builder: (_) => const CartPage()),
                                  );
                                },
                                icon: const Icon(Icons.shopping_bag_outlined),
                              ),
                              if (cartCount > 0)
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
                                      "$cartCount",
                                      style: theme.textTheme.labelSmall?.copyWith(
                                        color: theme.colorScheme.onPrimary,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          // ✅ Menu bar (NEW)
          const _MenuBar(),
        ],
      ),
    );
  }
}

class _MenuBar extends StatelessWidget {
  const _MenuBar();

  void _go(BuildContext context, _NavItem item) {
    final page = _pageFor(item.target);

    if (item.target == _NavTarget.home) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => page),
        (_) => false,
      );
      return;
    }

    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  Widget _pageFor(_NavTarget t) {
    switch (t) {
      case _NavTarget.home:
        return const WebHomePage();
      case _NavTarget.necklace:
        return const NecklacePage();
      case _NavTarget.earrings:
        return const EarringsPage();
      case _NavTarget.bangles:
        return const BanglesPage();
      case _NavTarget.kundan:
        return const KundanPage();
      case _NavTarget.anklets:
        return const AnkletsPage();
      case _NavTarget.bridal:
        return const BridalPage();
      case _NavTarget.collections:
        return const CollectionsPage();
      case _NavTarget.accessories:
        return const AccessoriesPage();
      case _NavTarget.buildASet:
        return const BuildASetPage();
      case _NavTarget.customization:
        // ✅ Replace with your real page if you already have it:
        // return const CustomizationPage();
        return const WebHomePage(); // fallback
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    final items = const <_NavItem>[
      _NavItem("Home", _NavTarget.home),
      _NavItem("Necklace", _NavTarget.necklace),
      _NavItem("Earrings", _NavTarget.earrings),
      _NavItem("Bangles", _NavTarget.bangles),
      _NavItem("Kundan", _NavTarget.kundan),
      _NavItem("Anklets", _NavTarget.anklets),
      _NavItem("Bridal", _NavTarget.bridal),
      _NavItem("Collections", _NavTarget.collections),
      _NavItem("Accessories", _NavTarget.accessories),
      _NavItem("Build a set", _NavTarget.buildASet),
      _NavItem("Customization", _NavTarget.customization),
    ];

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: cs.surface,
        border: Border(
          top: BorderSide(color: cs.outlineVariant.withOpacity(0.55)),
          bottom: BorderSide(color: cs.outlineVariant.withOpacity(0.55)),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final item = items[i];
                return _MenuPill(
                  label: item.label,
                  onTap: () => _go(context, item),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuPill extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _MenuPill({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          color: cs.surface,
          border: Border.all(color: cs.outlineVariant.withOpacity(0.75)),
        ),
        child: Center(
          child: Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}

enum _NavTarget {
  home,
  necklace,
  earrings,
  bangles,
  kundan,
  anklets,
  bridal,
  collections,
  accessories,
  buildASet,
  customization,
}

class _NavItem {
  final String label;
  final _NavTarget target;
  const _NavItem(this.label, this.target);
}

class _HeaderAccountSlot extends StatelessWidget {
  const _HeaderAccountSlot();

  void _goHome(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const WebHomePage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snap) {
        final user = snap.data;

        if (user == null) return const _AuthMenuButton();

        return AccountMenu(
          user: user,
          onSignedOut: () => _goHome(context),
        );
      },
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
              Navigator.pop(context);
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const LoginPage()));
            },
            onRegister: () {
              Navigator.pop(context);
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
        icon: const Icon(Icons.person_outline),
        tooltip: null,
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
        width: 300,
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
            Row(
              children: [
                const Icon(Icons.login_rounded),
                const SizedBox(width: 10),
                Expanded(
                  child: Text("Existing user", style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
                ),
                FilledButton(onPressed: onLogin, child: const Text("Login")),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.person_add_alt_1_outlined),
                const SizedBox(width: 10),
                Expanded(
                  child: Text("New user", style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
                ),
                FilledButton.tonal(onPressed: onRegister, child: const Text("Register")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key});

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
