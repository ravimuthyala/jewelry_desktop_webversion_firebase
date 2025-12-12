import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:jewelry_desktop/pages/wishlist_page.dart';

import 'package:jewelry_desktop/pages/account_page.dart'; // contains AccountPage + AccountSection

class AccountMenu extends StatelessWidget {
  final User user;
  final VoidCallback onSignedOut;

  const AccountMenu({
    super.key,
    required this.user,
    required this.onSignedOut,
  });

  String _displayName() {
    final name = (user.displayName ?? '').trim();
    if (name.isNotEmpty) return name;

    final email = (user.email ?? '').trim();
    if (email.contains('@')) return email.split('@').first;

    return "Account";
  }

  Future<void> _openMenu(BuildContext context, Offset topLeft, Size size) async {
    final overlay = Overlay.of(context).context.findRenderObject() as RenderBox;

    await showMenu(
      context: context,
      color: Colors.transparent,
      elevation: 0,
      position: RelativeRect.fromLTRB(
        topLeft.dx,
        topLeft.dy + size.height + 8,
        overlay.size.width - (topLeft.dx + size.width),
        0,
      ),
      items: [
        PopupMenuItem(
          enabled: false,
          padding: EdgeInsets.zero,
          child: _AccountMenuCard(
            onAccountTap: () {
              Navigator.pop(context);
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const AccountPage(
                    initialSection: AccountSection.myProfile,
                  ),
                ),
              );
            },
            onOrdersTap: () {
              Navigator.pop(context);
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const AccountPage(
                    initialSection: AccountSection.myOrders,
                  ),
                ),
              );
            },
            onReturnsTap: () {
              Navigator.pop(context);
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const AccountPage(
                    initialSection: AccountSection.myReturns,
                  ),
                ),
              );
            },
            onWalletTap: () {
              Navigator.pop(context);
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const AccountPage(
                    initialSection: AccountSection.myWallet,
                  ),
                ),
              );
            },
            onWishlistTap: () {
              Navigator.pop(context); // closes the popup menu
              Navigator.of(context, rootNavigator: true).push(
                MaterialPageRoute(builder: (_) => const WishlistPage()),
              );
            },
            onSignOutTap: () async {
              Navigator.pop(context);
              await FirebaseAuth.instance.signOut();
              onSignedOut();
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final name = _displayName();

    return Builder(
      builder: (ctx) => InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: () {
          final box = ctx.findRenderObject() as RenderBox;
          final overlay = Overlay.of(ctx).context.findRenderObject() as RenderBox;
          final topLeft = box.localToGlobal(Offset.zero, ancestor: overlay);
          _openMenu(ctx, topLeft, box.size);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.person_outline),
              const SizedBox(width: 8),
              Text(
                name,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccountMenuCard extends StatelessWidget {
  final VoidCallback onAccountTap;
  final VoidCallback onOrdersTap;
  final VoidCallback onReturnsTap;
  final VoidCallback onWalletTap;
  final VoidCallback onWishlistTap;
  final Future<void> Function() onSignOutTap;

  const _AccountMenuCard({
    required this.onAccountTap,
    required this.onOrdersTap,
    required this.onReturnsTap,
    required this.onWalletTap,
    required this.onWishlistTap,
    required this.onSignOutTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Material(
      color: Colors.transparent,
      child: Container(
        width: 280,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: cs.surface,
          border: Border.all(color: cs.outlineVariant.withOpacity(0.65)),
          boxShadow: const [
            BoxShadow(blurRadius: 26, offset: Offset(0, 16), color: Color(0x22000000)),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _MenuItem(icon: Icons.person_outline, label: "My Account", onTap: onAccountTap),
            _MenuItem(icon: Icons.receipt_long_outlined, label: "My Orders", onTap: onOrdersTap),
            _MenuItem(icon: Icons.assignment_return_outlined, label: "My Returns", onTap: onReturnsTap),
            _MenuItem(icon: Icons.account_balance_wallet_outlined, label: "My Wallet", onTap: onWalletTap),
            _MenuItem(icon: Icons.favorite_border, label: "My Wishlist", onTap: onWishlistTap),
            const SizedBox(height: 10),
            Divider(color: cs.outlineVariant.withOpacity(0.55)),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 44,
              child: OutlinedButton.icon(
                onPressed: () => onSignOutTap(),
                icon: const Icon(Icons.logout_rounded, size: 18),
                label: const Text("Sign out"),
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MenuItem({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Row(
          children: [
            Icon(icon, size: 20, color: cs.onSurfaceVariant),
            const SizedBox(width: 12),
            Text(label, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }
}
