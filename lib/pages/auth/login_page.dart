import 'package:flutter/material.dart';

import 'auth_shell.dart';
import 'auth_widgets.dart';
import 'social_page.dart';
import 'forgot_password_page.dart';
import 'forgot_user_page.dart';
import 'register_page.dart';
import 'auth_service_login.dart';
import '../../web_app.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final userOrEmail = TextEditingController();
  final password = TextEditingController();
final Authservicelogin _auth = Authservicelogin();

  bool obscure = true;
  bool loading = false;

  @override
  void dispose() {
    userOrEmail.dispose();
    password.dispose();
    super.dispose();
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  String _friendlyAuthError(Object e) {
    // FirebaseAuthException has .code and .message. We keep it safe + friendly.
    final s = e.toString();
    if (s.contains('wrong-password') || s.contains('INVALID_LOGIN_CREDENTIALS')) {
      return "Incorrect email/user id or password.";
    }
    if (s.contains('user-not-found')) {
      return "No account found with this email.";
    }
    if (s.contains('invalid-email')) {
      return "That email looks invalid.";
    }
    if (s.contains('network-request-failed')) {
      return "Network error. Please check your internet.";
    }
    if (s.contains('too-many-requests')) {
      return "Too many attempts. Try again later.";
    }
    return "Login failed. Please try again.";
  }

  Future<void> _handleLogin() async {
    final emailOrUser = userOrEmail.text.trim();
    final pass = password.text;

    if (emailOrUser.isEmpty || pass.isEmpty) {
      _toast("Please enter email/user id and password.");
      return;
    }

    setState(() => loading = true);
    try {
      // NOTE: This uses EMAIL login. If you truly want "User ID", store it in Firestore
      // and map userId -> email first, then call loginWithEmail().
      await _auth.loginWithEmail(email: emailOrUser, password: pass);

      if (!mounted) return;

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const WebHomePage()),
        (_) => false,
      );
    } catch (e) {
      if (!mounted) return;
      _toast(_friendlyAuthError(e));
    } finally {
      if (mounted) setState(() => loading = false);
    }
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
          mainAxisSize: MainAxisSize.min,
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
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const ForgotPasswordPage()),
                    );
                  },
                  child: const Text("Forgot password?"),
                ),
                TextButton(
                  onPressed: loading
                      ? null
                      : () => Navigator.of(context).push(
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
                onPressed: loading ? null : _handleLogin,
                child: loading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text("Login"),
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
                  onPressed: loading
                      ? null
                      : () => Navigator.of(context).pushReplacement(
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
