import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AccountProfilePage extends StatefulWidget {
  const AccountProfilePage({super.key});

  @override
  State<AccountProfilePage> createState() => _AccountProfilePageState();
}

class _AccountProfilePageState extends State<AccountProfilePage> {
  bool editingName = false;

  Future<void> _pickAndUploadProfilePhoto() async {
    // TODO: integrate image_picker_web + Firebase Storage
    // For now: just show a message
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("TODO: Upload profile photo")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final user = FirebaseAuth.instance.currentUser;

    final name = (user?.displayName?.trim().isNotEmpty ?? false) ? user!.displayName!.trim() : "Guest";
    final email = user?.email ?? "—";
    final uid = user?.uid ?? "—";
    final provider = user?.providerData.isNotEmpty == true ? (user!.providerData.first.providerId) : "password";
    final verified = user?.emailVerified == true;

    Widget sectionHeader(String title, {required VoidCallback onEdit, String? helper}) {
      return Row(
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
              if (helper != null) ...[
                const SizedBox(height: 2),
                Text(helper, style: theme.textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
              ],
            ]),
          ),
          FilledButton.tonal(
            onPressed: onEdit,
            child: const Text("Edit"),
          )
        ],
      );
    }

    Widget kv(String k, String v) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              SizedBox(
                width: 120,
                child: Text(k, style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
              ),
              Expanded(child: Text(v, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700))),
            ],
          ),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Account", style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 12),

        // ✅ Profile photo row (with edit)
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            color: cs.surfaceContainerHighest,
            border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 34,
                backgroundColor: cs.primary.withOpacity(0.12),
                backgroundImage: (user?.photoURL != null) ? NetworkImage(user!.photoURL!) : null,
                child: (user?.photoURL == null)
                    ? Text(
                        name.isNotEmpty ? name[0].toUpperCase() : "U",
                        style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
                      )
                    : null,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(name, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 2),
                  Text(email, style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                ]),
              ),
              FilledButton.icon(
                onPressed: _pickAndUploadProfilePhoto,
                icon: const Icon(Icons.photo_camera_outlined, size: 18),
                label: const Text("Change photo"),
              ),
            ],
          ),
        ),

        const SizedBox(height: 14),

        // ✅ Single “stacked” box: sections one below another with dividers
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            color: cs.surfaceContainerHighest,
            border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Account details
              sectionHeader(
                "Account details",
                helper: "Update your personal information",
                onEdit: () => setState(() => editingName = !editingName),
              ),
              const SizedBox(height: 12),
              if (!editingName) ...[
                kv("Name", name),
                kv("Email", email),
                kv("UID", uid),
              ] else ...[
                TextField(
                  decoration: const InputDecoration(labelText: "Name"),
                  controller: TextEditingController(text: name),
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton(
                    onPressed: () {
                      // TODO: update displayName in FirebaseAuth
                      setState(() => editingName = false);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("TODO: Save name")),
                      );
                    },
                    child: const Text("Save"),
                  ),
                )
              ],

              const SizedBox(height: 14),
              Divider(color: cs.outlineVariant.withOpacity(0.7)),
              const SizedBox(height: 14),

              // Security
              sectionHeader(
                "Security",
                helper: "Verify your email & manage sign-in",
                onEdit: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Use Change password from the left menu.")),
                  );
                },
              ),
              const SizedBox(height: 12),
              kv("Provider", provider),
              kv("Email verified", verified ? "Yes" : "No"),
              const SizedBox(height: 10),
              if (!verified)
                OutlinedButton.icon(
                  onPressed: () async {
                    try {
                      await user?.sendEmailVerification();
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Verification email sent")),
                      );
                    } catch (_) {
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Could not send verification email")),
                      );
                    }
                  },
                  icon: const Icon(Icons.mark_email_read_outlined, size: 18),
                  label: const Text("Send verification email"),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
