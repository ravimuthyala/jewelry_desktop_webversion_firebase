import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'widgets/site_chrome.dart';
import '../state/address_store.dart';
import '../models/address.dart';

class MyAddressesPage extends StatelessWidget {
  const MyAddressesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    // ✅ store exposes `addresses` (not items)
    final addresses = context.watch<AddressStore>().addresses;

    return Scaffold(
      backgroundColor: cs.surface,
      body: Column(
        children: [
          const SiteHeader(),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "My Addresses",
                                    style: theme.textTheme.headlineSmall?.copyWith(
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    "Manage your saved delivery addresses for a faster checkout experience.",
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      color: cs.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            FilledButton.icon(
                              onPressed: () => _openAddressSheet(context),
                              icon: const Icon(Icons.add_location_alt_outlined),
                              label: const Text("Add new address"),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Divider(color: cs.outlineVariant.withOpacity(0.6)),
                        const SizedBox(height: 14),

                        if (addresses.isEmpty)
                          _EmptyState(onAdd: () => _openAddressSheet(context))
                        else
                          LayoutBuilder(
                            builder: (context, c) {
                              final cols = c.maxWidth >= 980 ? 2 : 1;
                              return GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: addresses.length,
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: cols,
                                  crossAxisSpacing: 14,
                                  mainAxisSpacing: 14,
                                  childAspectRatio: cols == 2 ? 2.7 : 2.1,
                                ),
                                itemBuilder: (_, i) => _AddressCard(
                                  address: addresses[i],
                                  onEdit: () => _openAddressSheet(context, edit: addresses[i]),
                                ),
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
          ),
        ],
      ),
    );
  }

  void _openAddressSheet(BuildContext context, {Address? edit}) {
    showDialog(
      context: context,
      builder: (_) => _AddressEditorDialog(existing: edit),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onAdd;
  const _EmptyState({required this.onAdd});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: cs.surfaceContainerHighest,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Row(
        children: [
          Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              color: Colors.white,
              border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
            ),
            child: const Icon(Icons.location_on_outlined, size: 42),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("No saved addresses",
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 6),
                Text(
                  "Add an address to make checkout quicker.",
                  style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerLeft,
                  child: FilledButton.icon(
                    onPressed: onAdd,
                    icon: const Icon(Icons.add),
                    label: const Text("Add address"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AddressCard extends StatelessWidget {
  final Address address;
  final VoidCallback onEdit;
  const _AddressCard({required this.address, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: cs.surfaceContainerHighest,
        border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (address.isDefault)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: cs.primary.withOpacity(0.12),
                    border: Border.all(color: cs.primary.withOpacity(0.30)),
                  ),
                  child: Text(
                    "DEFAULT ADDRESS",
                    style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w900),
                  ),
                )
              else
                Text(
                  "SAVED ADDRESS",
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: cs.onSurfaceVariant,
                  ),
                ),
              const Spacer(),
              IconButton(
                tooltip: "Edit",
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined),
              ),
              IconButton(
                tooltip: "Delete",
                onPressed: () => context.read<AddressStore>().remove(address.id),
                icon: const Icon(Icons.delete_outline),
              ),
            ],
          ),
          const SizedBox(height: 10),

          Text(address.fullName,
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          Text("${address.phone} • ${address.email}",
              style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),

          const SizedBox(height: 10),
          Text(
            _formatAddress(address),
            style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant, height: 1.35),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),

          const Spacer(),

          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: address.isDefault
                      ? null
                      : () => context.read<AddressStore>().setDefault(address.id),
                  icon: const Icon(Icons.verified_outlined, size: 18),
                  label: Text(address.isDefault ? "Default" : "Set default"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static String _formatAddress(Address a) {
    final line2 = a.line2.trim().isEmpty ? "" : "${a.line2.trim()}, ";
    return "${a.line1.trim()}, $line2${a.city.trim()}, ${a.state.trim()} - ${a.pincode.trim()}";
  }
}

class _AddressEditorDialog extends StatefulWidget {
  final Address? existing;
  const _AddressEditorDialog({this.existing});

  @override
  State<_AddressEditorDialog> createState() => _AddressEditorDialogState();
}

class _AddressEditorDialogState extends State<_AddressEditorDialog> {
  late final TextEditingController fullName;
  late final TextEditingController phone;
  late final TextEditingController email;

  late final TextEditingController line1;
  late final TextEditingController line2;
  late final TextEditingController city;
  late final TextEditingController state;
  late final TextEditingController pincode;

  bool isDefault = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;

    fullName = TextEditingController(text: e?.fullName ?? "");
    phone = TextEditingController(text: e?.phone ?? "");
    email = TextEditingController(text: e?.email ?? "");

    line1 = TextEditingController(text: e?.line1 ?? "");
    line2 = TextEditingController(text: e?.line2 ?? "");
    city = TextEditingController(text: e?.city ?? "");
    state = TextEditingController(text: e?.state ?? "");
    pincode = TextEditingController(text: e?.pincode ?? "");

    isDefault = e?.isDefault ?? false;
  }

  @override
  void dispose() {
    fullName.dispose();
    phone.dispose();
    email.dispose();
    line1.dispose();
    line2.dispose();
    city.dispose();
    state.dispose();
    pincode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    InputDecoration deco(String hint) => InputDecoration(
          hintText: hint,
          isDense: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        );

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Container(
        width: 680,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: cs.surface,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    widget.existing == null ? "Add address" : "Edit address",
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(child: TextField(controller: fullName, decoration: deco("Full name"))),
                  const SizedBox(width: 12),
                  Expanded(child: TextField(controller: phone, decoration: deco("Phone"))),
                ],
              ),
              const SizedBox(height: 12),

              TextField(controller: email, decoration: deco("Email")),
              const SizedBox(height: 12),

              TextField(controller: line1, decoration: deco("Address line 1")),
              const SizedBox(height: 12),
              TextField(controller: line2, decoration: deco("Address line 2 (optional)")),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(child: TextField(controller: city, decoration: deco("City"))),
                  const SizedBox(width: 12),
                  Expanded(child: TextField(controller: state, decoration: deco("State"))),
                  const SizedBox(width: 12),
                  Expanded(child: TextField(controller: pincode, decoration: deco("Pincode"))),
                ],
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Checkbox(
                    value: isDefault,
                    onChanged: (v) => setState(() => isDefault = v ?? false),
                  ),
                  Text(
                    "Make this my default address",
                    style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton(
                      onPressed: _save,
                      child: const Text("Save"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _save() {
    String t(String s) => s.trim();

    if (t(fullName.text).isEmpty ||
        t(phone.text).isEmpty ||
        t(email.text).isEmpty ||
        t(line1.text).isEmpty ||
        t(city.text).isEmpty ||
        t(state.text).isEmpty ||
        t(pincode.text).isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all required fields.")),
      );
      return;
    }

    final store = context.read<AddressStore>();
    final id = widget.existing?.id ?? "addr_${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(9999)}";

    final addr = Address(
      id: id,
      fullName: t(fullName.text),
      phone: t(phone.text),
      email: t(email.text),
      line1: t(line1.text),
      line2: t(line2.text),
      city: t(city.text),
      state: t(state.text),
      pincode: t(pincode.text),
      isDefault: isDefault,
    );

    // ✅ single method for create/update
    store.upsert(addr);

    Navigator.pop(context);
  }
}