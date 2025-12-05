import 'package:flutter/material.dart';
import 'login_page.dart';
import 'register_page.dart';

class AuthMenuButton extends StatelessWidget {
  const AuthMenuButton({super.key});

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
          child: _Card(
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
        tooltip: "Account",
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

class _Card extends StatelessWidget {
  final VoidCallback onLogin;
  final VoidCallback onRegister;

  const _Card({required this.onLogin, required this.onRegister});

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
            _RowTile(icon: Icons.person_add_alt_1_outlined, title: "New user", buttonText: "Register", onPressed: onRegister),
            const SizedBox(height: 10),
            _RowTile(icon: Icons.login_rounded, title: "Existing user", buttonText: "Login", onPressed: onLogin),
          ],
        ),
      ),
    );
  }
}

class _RowTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String buttonText;
  final VoidCallback onPressed;

  const _RowTile({
    required this.icon,
    required this.title,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: cs.surfaceContainerHighest,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.55)),
      ),
      child: Row(
        children: [
          Icon(icon),
          const SizedBox(width: 10),
          Expanded(child: Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900))),
          FilledButton.tonal(onPressed: onPressed, child: Text(buttonText)),
        ],
      ),
    );
  }
}
