import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:jewelry_desktop/pages/widgets/site_chrome.dart';
import 'account_profile_page.dart';
import 'communication_preferences_page.dart';
import 'change_password_page.dart';
import 'account_order_page.dart';
import 'package:jewelry_desktop/pages/wishlist_page.dart';
import 'my_returns_page.dart';
import 'account_addresses_page.dart';
import 'account_wallet_page.dart';
enum AccountSection {
  myProfile,
  changePassword,
  communicationPreferences,
  myOrders,
  myReturns,
  myAddresses,
  myWallet,
  myWishlist,
}

class AccountPage extends StatefulWidget {
  const AccountPage({super.key, this.initialSection = AccountSection.myProfile});

  final AccountSection initialSection;

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  late AccountSection section;
  bool accountExpanded = true;

  @override
  void initState() {
    super.initState();
    section = widget.initialSection;
    // auto-expand Account group if initial page is inside it
    if (section == AccountSection.myProfile ||
        section == AccountSection.changePassword ||
        section == AccountSection.communicationPreferences) {
      accountExpanded = true;
    }
  }

  void _go(AccountSection s) {
    setState(() => section = s);
  }

  Widget _body() {
    switch (section) {
      case AccountSection.myProfile:
        return const AccountProfilePage();
      case AccountSection.communicationPreferences:
        return const CommunicationPreferencesPage();
      case AccountSection.changePassword:
         return const ChangePasswordPage();
      case AccountSection.myOrders:
         return const AccountOrdersPage();
      case AccountSection.myReturns:
        return const MyReturnsPage();
      case AccountSection.myAddresses:
        return const AccountAddressesPage();
      case AccountSection.myWallet:
        return const AccountWalletPage();
      case AccountSection.myWishlist:
        return const WishlistPageBody();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: cs.surface,
      body: Column(
        children: [
          const SiteHeader(),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Breadcrumb
                      Row(
                        children: [
                          Icon(Icons.home_outlined, color: cs.onSurfaceVariant, size: 18),
                          const SizedBox(width: 8),
                          Text("Home", style: TextStyle(color: cs.onSurfaceVariant)),
                          const SizedBox(width: 8),
                          Icon(Icons.chevron_right, size: 18, color: cs.onSurfaceVariant),
                          const SizedBox(width: 8),
                          Text("Account", style: TextStyle(color: cs.onSurfaceVariant)),
                          const SizedBox(width: 8),
                          Icon(Icons.chevron_right, size: 18, color: cs.onSurfaceVariant),
                          const SizedBox(width: 8),
                          Text(_titleFor(section), style: TextStyle(fontWeight: FontWeight.w800, color: cs.onSurface)),
                        ],
                      ),
                      const SizedBox(height: 14),

                      LayoutBuilder(
                        builder: (context, c) {
                          final showSidebar = c.maxWidth >= 980;

                          if (!showSidebar) {
                            // mobile/tablet: show nav as a dropdown
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _MobileSectionPicker(
                                  value: section,
                                  onChanged: (v) => _go(v),
                                  accountExpanded: accountExpanded,
                                  onToggleAccount: () => setState(() => accountExpanded = !accountExpanded),
                                ),
                                const SizedBox(height: 12),
                                _body(),
                              ],
                            );
                          }

                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 320,
                                child: _AccountSidebar(
                                  userName: (user?.displayName?.trim().isNotEmpty ?? false)
                                      ? user!.displayName!.trim()
                                      : "Guest",
                                  email: user?.email ?? "—",
                                  accountExpanded: accountExpanded,
                                  onToggleAccount: () => setState(() => accountExpanded = !accountExpanded),
                                  active: section,
                                  onSelect: _go,
                                  onSignOut: () async {
                                    await FirebaseAuth.instance.signOut();
                                    if (!mounted) return;
                                    Navigator.of(context).popUntil((r) => r.isFirst);
                                  },
                                ),
                              ),
                              const SizedBox(width: 18),
                              Expanded(child: _body()),
                            ],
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
          ),
        ],
      ),
    );
  }
}

String _titleFor(AccountSection s) {
  switch (s) {
    case AccountSection.myProfile:
      return "My profile";
    case AccountSection.changePassword:
      return "Change password";
    case AccountSection.communicationPreferences:
      return "Communication preferences";
    case AccountSection.myOrders:
      return "My Orders";
    case AccountSection.myReturns:
      return "My Returns";
    case AccountSection.myAddresses:
      return "My Addresses";
    case AccountSection.myWallet:
      return "My Wallet";
    case AccountSection.myWishlist:
      return "My Wishlist";
  }
}

/// Left navigation
class _AccountSidebar extends StatelessWidget {
  const _AccountSidebar({
    required this.userName,
    required this.email,
    required this.accountExpanded,
    required this.onToggleAccount,
    required this.active,
    required this.onSelect,
    required this.onSignOut,
  });

  final String userName;
  final String email;

  final bool accountExpanded;
  final VoidCallback onToggleAccount;

  final AccountSection active;
  final ValueChanged<AccountSection> onSelect;

  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    Widget navItem({
      required IconData icon,
      required String label,
      required AccountSection value,
      EdgeInsets padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      bool indented = false,
    }) {
      final selected = active == value;
      return InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => onSelect(value),
        child: Container(
          padding: padding.copyWith(left: (indented ? 44 : 12)),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: selected ? cs.primary.withOpacity(0.12) : Colors.transparent,
            border: selected ? Border.all(color: cs.primary.withOpacity(0.35)) : null,
          ),
          child: Row(
            children: [
              if (!indented) ...[
                Icon(icon, size: 18, color: selected ? cs.primary : cs.onSurfaceVariant),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: selected ? FontWeight.w900 : FontWeight.w700,
                    color: selected ? cs.onSurface : cs.onSurfaceVariant,
                  ),
                ),
              ),
              if (!indented && value == AccountSection.myProfile) const SizedBox.shrink(),
            ],
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: cs.surfaceContainerHighest,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // User mini-card
          Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: cs.primary.withOpacity(0.15),
                child: Text(userName.isNotEmpty ? userName[0].toUpperCase() : "U",
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(userName, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 2),
                  Text(email, style: theme.textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                ]),
              ),
            ],
          ),

          const SizedBox(height: 14),
          Divider(color: cs.outlineVariant.withOpacity(0.7)),
          const SizedBox(height: 10),

          // ✅ Account group (clickable)
          InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onToggleAccount,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: cs.primary.withOpacity(0.08),
                border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
              ),
              child: Row(
                children: [
                  Icon(Icons.person_outline, size: 18, color: cs.onSurfaceVariant),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text("Account", style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900)),
                  ),
                  Icon(accountExpanded ? Icons.expand_less : Icons.expand_more, color: cs.onSurfaceVariant),
                ],
              ),
            ),
          ),

          const SizedBox(height: 8),

          if (accountExpanded) ...[
            navItem(
              icon: Icons.badge_outlined,
              label: "My profile",
              value: AccountSection.myProfile,
              indented: true,
            ),
            navItem(
              icon: Icons.lock_outline,
              label: "Change password",
              value: AccountSection.changePassword,
              indented: true,
            ),
            navItem(
              icon: Icons.mark_email_read_outlined,
              label: "Communication Preferences",
              value: AccountSection.communicationPreferences,
              indented: true,
            ),
            const SizedBox(height: 8),
          ],

          navItem(icon: Icons.receipt_long_outlined, label: "My Orders", value: AccountSection.myOrders),
          const SizedBox(height: 6),
          navItem(icon: Icons.assignment_return_outlined, label: "My Returns", value: AccountSection.myReturns),
          const SizedBox(height: 6),
          navItem(icon: Icons.location_on_outlined, label: "My Addresses", value: AccountSection.myAddresses),
          const SizedBox(height: 6),
          navItem(icon: Icons.account_balance_wallet_outlined, label: "My Wallet", value: AccountSection.myWallet),
          const SizedBox(height: 6),
          navItem(icon: Icons.favorite_border, label: "My Wishlist", value: AccountSection.myWishlist),

          const SizedBox(height: 14),
          Divider(color: cs.outlineVariant.withOpacity(0.7)),
          const SizedBox(height: 10),

          // Sign out pinned at bottom
          OutlinedButton.icon(
            onPressed: onSignOut,
            icon: const Icon(Icons.logout_rounded, size: 18),
            label: const Text("Sign out"),
          ),
        ],
      ),
    );
  }
}

class _MobileSectionPicker extends StatelessWidget {
  const _MobileSectionPicker({
    required this.value,
    required this.onChanged,
    required this.accountExpanded,
    required this.onToggleAccount,
  });

  final AccountSection value;
  final ValueChanged<AccountSection> onChanged;
  final bool accountExpanded;
  final VoidCallback onToggleAccount;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Row(
        children: [
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<AccountSection>(
                value: value,
                items: AccountSection.values
                    .map((s) => DropdownMenuItem(value: s, child: Text(_titleFor(s))))
                    .toList(),
                onChanged: (v) {
                  if (v != null) onChanged(v);
                },
              ),
            ),
          ),
          IconButton(
            onPressed: onToggleAccount,
            icon: Icon(accountExpanded ? Icons.expand_less : Icons.expand_more),
            tooltip: "Toggle Account menu",
          )
        ],
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  final String title;
  const _Placeholder({required this.title});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: cs.surfaceContainerHighest,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Text(title),
    );
  }
}
