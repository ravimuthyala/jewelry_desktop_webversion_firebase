import 'package:flutter/material.dart';

class ForgotUserIdPage extends StatefulWidget {
  const ForgotUserIdPage({super.key});
  @override
  State<ForgotUserIdPage> createState() => _ForgotUserIdPageState();
}

class _ForgotUserIdPageState extends State<ForgotUserIdPage> {
  final emailOrPhone = TextEditingController();

  @override
  void dispose() {
    emailOrPhone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      backgroundColor: cs.surface,
      appBar: AppBar(title: const Text("Recover User ID")),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: cs.surface,
                border: Border.all(color: cs.outlineVariant.withOpacity(0.65)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Forgot your User ID?", style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  Text(
                    "Enter your email or phone. We’ll send your User ID.",
                    style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: emailOrPhone,
                    decoration: InputDecoration(
                      hintText: "Email or phone",
                      prefixIcon: const Icon(Icons.person_search_outlined),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: FilledButton.tonal(
                      onPressed: () {
                        // TODO: send user id recovery
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Recover User ID (TODO)")));
                      },
                      child: const Text("Send User ID"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
