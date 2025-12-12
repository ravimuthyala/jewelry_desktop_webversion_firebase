import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../web_app.dart';
import 'auth_shell.dart';
import 'auth_widgets.dart';
import 'social_page.dart';
import 'login_page.dart';
import 'auth_service.dart';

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
  bool loading = false;

  final AuthService _auth = AuthService();

  @override
  void dispose() {
    fullName.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

  void _toast(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  String? _validate() {
    final name = fullName.text.trim();
    final mail = email.text.trim();
    final pass = password.text;

    if (name.isEmpty) return "Please enter full name";
    if (mail.isEmpty || !mail.contains('@')) return "Please enter a valid email";
    if (pass.length < 6) return "Password must be at least 6 characters";
    return null;
  }

  String _friendlyRegisterError(Object e) {
    if (e is TimeoutException) {
      return "Request timed out. Check Firebase setup / internet.";
    }
    if (e is FirebaseAuthException) {
      switch (e.code) {
        case 'email-already-in-use':
          return "This email is already registered. Please login.";
        case 'invalid-email':
          return "That email address looks invalid.";
        case 'weak-password':
          return "Password is too weak. Use at least 6 characters.";
        case 'operation-not-allowed':
          return "Email/password sign-in is disabled in Firebase Console.";
        case 'network-request-failed':
          return "Network error. Please check your internet.";
        default:
          return e.message ?? "Registration failed. Please try again.";
      }
    }
    return "Registration failed: $e";
  }

  Future<void> _handleRegister() async {
    final err = _validate();
    if (err != null) {
      _toast(err);
      return;
    }

    final name = fullName.text.trim();
    final mail = email.text.trim();
    final pass = password.text;

    setState(() => loading = true);

    try {
      // ⏱️ Prevent infinite spinner if Firestore/auth hangs
      final cred = await _auth
          .registerWithEmail(fullName: name, email: mail, password: pass)
          .timeout(const Duration(seconds: 12));

      // optional: update display name (your AuthService already does this, safe anyway)
      await cred.user?.updateDisplayName(name);

      if (!mounted) return;
      _toast("Account created!");

      // Go to login (or home)
      if (!mounted) return;

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const WebHomePage()),
        (_) => false,
      );
    } catch (e) {
      _toast(_friendlyRegisterError(e));
    } finally {
      if (mounted) setState(() => loading = false);
    }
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
                  onGoogle: loading ? () {} : () => _toast("Google register (TODO)"),
                  onFacebook: loading ? () {} : () => _toast("Facebook register (TODO)"),
                  onPayPal: loading ? () {} : () => _toast("PayPal register (TODO)"),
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
                    onPressed: loading ? null : _handleRegister,
                    child: loading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text("Register"),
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
                      onPressed: loading
                          ? null
                          : () => Navigator.of(context).pushReplacement(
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
