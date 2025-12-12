import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _formKey = GlobalKey<FormState>();

  final _current = TextEditingController();
  final _next = TextEditingController();
  final _confirm = TextEditingController();

  bool _loading = false;
  bool _showCurrent = false;
  bool _showNext = false;
  bool _showConfirm = false;

  @override
  void dispose() {
    _current.dispose();
    _next.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  String? _required(String? v) => (v == null || v.trim().isEmpty) ? "Required" : null;

  String? _validateNew(String? v) {
    final s = (v ?? "").trim();
    if (s.isEmpty) return "Required";
    if (s.length < 6) return "Minimum 6 characters";
    return null;
  }

  String _friendlyAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'wrong-password':
        return "Current password is incorrect.";
      case 'requires-recent-login':
        return "For security, please sign in again and retry.";
      case 'weak-password':
        return "New password is too weak.";
      case 'too-many-requests':
        return "Too many attempts. Try again later.";
      default:
        return e.message ?? "Authentication error: ${e.code}";
    }
  }

  Future<void> _submit() async {
    if (_loading) return;
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _snack("You are not signed in.");
      return;
    }
    if (user.email == null || user.email!.isEmpty) {
      _snack("This account has no email. Password change not available.");
      return;
    }

    if (!(_formKey.currentState?.validate() ?? false)) return;

    final currentPassword = _current.text.trim();
    final newPassword = _next.text.trim();
    final confirmPassword = _confirm.text.trim();

    if (newPassword != confirmPassword) {
      _snack("New passwords do not match.");
      return;
    }
    if (currentPassword == newPassword) {
      _snack("New password must be different from current password.");
      return;
    }

    setState(() => _loading = true);
    try {
      // ✅ Re-authenticate (required by Firebase for sensitive operations)
      final cred = EmailAuthProvider.credential(
        email: user.email!,
        password: currentPassword,
      );
      await user.reauthenticateWithCredential(cred);

      // ✅ Update password
      await user.updatePassword(newPassword);

      // Optional: force refresh
      await user.reload();

      _current.clear();
      _next.clear();
      _confirm.clear();

      _snack("Password updated successfully.");
    } on FirebaseAuthException catch (e) {
      _snack(_friendlyAuthError(e));
    } catch (_) {
      _snack("Something went wrong. Please try again.");
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    InputDecoration deco(String hint, {Widget? suffix}) => InputDecoration(
          hintText: hint,
          suffixIcon: suffix,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          isDense: true,
        );

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: cs.surfaceContainerHighest,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Change password",
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 14),

              Text("Current password", style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _current,
                obscureText: !_showCurrent,
                validator: _required,
                decoration: deco(
                  "Enter current password",
                  suffix: IconButton(
                    onPressed: () => setState(() => _showCurrent = !_showCurrent),
                    icon: Icon(_showCurrent ? Icons.visibility_off : Icons.visibility),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              Text("New password", style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _next,
                obscureText: !_showNext,
                validator: _validateNew,
                decoration: deco(
                  "Enter new password",
                  suffix: IconButton(
                    onPressed: () => setState(() => _showNext = !_showNext),
                    icon: Icon(_showNext ? Icons.visibility_off : Icons.visibility),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              Text("Confirm new password", style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _confirm,
                obscureText: !_showConfirm,
                validator: _required,
                decoration: deco(
                  "Re-enter new password",
                  suffix: IconButton(
                    onPressed: () => setState(() => _showConfirm = !_showConfirm),
                    icon: Icon(_showConfirm ? Icons.visibility_off : Icons.visibility),
                  ),
                ),
              ),
              const SizedBox(height: 18),

              SizedBox(
                height: 46,
                child: FilledButton(
                  onPressed: _loading ? null : _submit,
                  child: _loading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text("Save changes"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
