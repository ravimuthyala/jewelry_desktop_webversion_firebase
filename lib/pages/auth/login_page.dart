import 'package:flutter/material.dart';

import 'auth_shell.dart';
import 'auth_widgets.dart';
import 'social_page.dart';
import 'forgot_password_page.dart';
import 'forgot_user_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final userOrEmail = TextEditingController();
  final password = TextEditingController();
  bool obscure = true;

  @override
  void dispose() {
    userOrEmail.dispose();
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
      title: "Welcome back",
      subtitle: "Login using your User ID / Email and password.",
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
          mainAxisSize: MainAxisSize.min, // ✅ avoids layout issues
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SocialAuthRow(
              onGoogle: () => _toast("Google login (TODO)"),
              onFacebook: () => _toast("Facebook login (TODO)"),
              onPayPal: () => _toast("PayPal login (TODO)"),
            ),
            const SizedBox(height: 18),
            Divider(color: cs.outlineVariant.withOpacity(0.7)),
            const SizedBox(height: 18),

            AuthTextField(
              controller: userOrEmail,
              hint: "User ID or Email",
              prefix: const Icon(Icons.person_outline),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 12),

            AuthTextField(
              controller: password,
              hint: "Password",
              prefix: const Icon(Icons.lock_outline),
              obscure: obscure,
              suffix: IconButton(
                onPressed: () => setState(() => obscure = !obscure),
                icon: Icon(obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined),
              ),
            ),

            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const ForgotPasswordPage()),
                  ),
                  child: const Text("Forgot password?"),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const ForgotUserIdPage()),
                  ),
                  child: const Text("Forgot User ID?"),
                ),
              ],
            ),

            const SizedBox(height: 6),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  textStyle: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900),
                ),
                onPressed: () => _toast("Login (TODO backend)"),
                child: const Text("Login"),
              ),
            ),

            const SizedBox(height: 12),
            Row(
              children: [
                Text(
                  "New here?",
                  style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const RegisterPage()),
                  ),
                  child: const Text("Create an account"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
