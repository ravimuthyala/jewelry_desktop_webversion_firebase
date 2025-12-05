import 'package:flutter/material.dart';

import 'auth_shell.dart';
import 'auth_widgets.dart';
import 'social_page.dart';
import 'login_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final fullName = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  bool obscure = true;

  @override
  void dispose() {
    fullName.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

      return AuthShell(
        title: "Create your account",
        subtitle: "Register with email or continue with Google, Facebook or PayPal.",
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: cs.outlineVariant.withOpacity(0.55)),
                color: cs.surface,
                boxShadow: const [
                  BoxShadow(blurRadius: 22, offset: Offset(0, 14), color: Color(0x12000000)),
                ],
              ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SocialAuthRow(
                  onGoogle: () => _toast("Google register (TODO)"),
                  onFacebook: () => _toast("Facebook register (TODO)"),
                  onPayPal: () => _toast("PayPal register (TODO)"),
                ),
                const SizedBox(height: 18),
                Divider(color: cs.outlineVariant.withOpacity(0.7)),
                const SizedBox(height: 18),

                AuthTextField(
                  controller: fullName,
                  hint: "Full name",
                  prefix: const Icon(Icons.badge_outlined),
                ),
                const SizedBox(height: 12),
                AuthTextField(
                  controller: email,
                  hint: "Email",
                  prefix: const Icon(Icons.mail_outline),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 12),
                AuthTextField(
                  controller: password,
                  hint: "Create password",
                  prefix: const Icon(Icons.lock_outline),
                  obscure: obscure,
                  suffix: IconButton(
                    onPressed: () => setState(() => obscure = !obscure),
                    icon: Icon(obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                  ),
                ),

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: FilledButton.tonal(
                    style: FilledButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      textStyle: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900),
                    ),
                    onPressed: () => _toast("Register (TODO backend)"),
                    child: const Text("Register"),
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    Text(
                      "Already have an account?",
                      style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (_) => const LoginPage()),
                      ),
                      child: const Text("Login"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
