import 'package:flutter/material.dart';

class AccountAddressesPage extends StatefulWidget {
  const AccountAddressesPage({super.key});

  @override
  State<AccountAddressesPage> createState() => _AccountAddressesPageState();
}

class _AccountAddressesPageState extends State<AccountAddressesPage> {
  final List<_Address> _addresses = [
    _Address(
      name: "Guest",
      phone: "+91 90000 00000",
      line1: "221B, MG Road",
      line2: "Near City Mall",
      city: "Bengaluru",
      state: "Karnataka",
      pincode: "560001",
      isDefault: true,
    ),
  ];

  void _openAddEdit({int? index}) {
    final existing = index == null ? null : _addresses[index];
    showDialog(
      context: context,
      builder: (_) => _AddressDialog(
        initial: existing,
        onSave: (addr) {
          setState(() {
            if (index == null) {
              _addresses.add(addr);
            } else {
              _addresses[index] = addr;
            }
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              "My Addresses",
              style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
            ),
            const Spacer(),
            FilledButton.icon(
              onPressed: () => _openAddEdit(),
              icon: const Icon(Icons.add_rounded),
              label: const Text("Add new"),
            ),
          ],
        ),
        const SizedBox(height: 12),

        if (_addresses.isEmpty)
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              color: cs.surfaceContainerHighest,
              border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
            ),
            child: Row(
              children: [
                Container(
                  width: 74,
                  height: 74,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                    border: Border.all(color: cs.outlineVariant.withOpacity(0.9)),
                  ),
                  child: const Icon(Icons.location_on_outlined, size: 34),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("No addresses yet",
                          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                      const SizedBox(height: 6),
                      Text("Add a delivery address to speed up checkout.",
                          style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                    ],
                  ),
                ),
              ],
            ),
          )
        else
          ...List.generate(_addresses.length, (i) {
            final a = _addresses[i];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),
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
                      Text(a.name, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                      const SizedBox(width: 10),
                      if (a.isDefault)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(999),
                            color: cs.primary.withOpacity(0.12),
                            border: Border.all(color: cs.primary.withOpacity(0.35)),
                          ),
                          child: Text("Default",
                              style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w900)),
                        ),
                      const Spacer(),
                      IconButton(
                        tooltip: "Edit",
                        onPressed: () => _openAddEdit(index: i),
                        icon: const Icon(Icons.edit_outlined),
                      ),
                      IconButton(
                        tooltip: "Delete",
                        onPressed: () => setState(() => _addresses.removeAt(i)),
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(a.phone, style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
                  const SizedBox(height: 10),
                  Text(
                    "${a.line1}\n${a.line2}\n${a.city}, ${a.state} - ${a.pincode}",
                    style: theme.textTheme.bodyLarge?.copyWith(height: 1.35),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: () {
                          setState(() {
                            for (final x in _addresses) {
                              x.isDefault = false;
                            }
                            a.isDefault = true;
                          });
                        },
                        icon: const Icon(Icons.check_circle_outline),
                        label: const Text("Set default"),
                      ),
                      const SizedBox(width: 10),
                      FilledButton.tonal(
                        onPressed: () {},
                        child: const Text("Deliver here"),
                      ),
                    ],
                  )
                ],
              ),
            );
          }),
      ],
    );
  }
}

class _Address {
  final String name;
  final String phone;
  final String line1;
  final String line2;
  final String city;
  final String state;
  final String pincode;
  bool isDefault;

  _Address({
    required this.name,
    required this.phone,
    required this.line1,
    this.line2 ="",
    required this.city,
    required this.state,
    required this.pincode,
    this.isDefault = false,
  });
}

class _AddressDialog extends StatefulWidget {
  final _Address? initial;
  final ValueChanged<_Address> onSave;
  const _AddressDialog({required this.initial, required this.onSave});

  @override
  State<_AddressDialog> createState() => _AddressDialogState();
}

class _AddressDialogState extends State<_AddressDialog> {
  late final TextEditingController name;
  late final TextEditingController phone;
  late final TextEditingController line1;
  late final TextEditingController line2;
  late final TextEditingController city;
  late final TextEditingController state;
  late final TextEditingController pincode;
  bool isDefault = false;

  @override
  void initState() {
    super.initState();
    final a = widget.initial;
    name = TextEditingController(text: a?.name ?? "");
    phone = TextEditingController(text: a?.phone ?? "");
    line1 = TextEditingController(text: a?.line1 ?? "");
    line2 = TextEditingController(text: a?.line2 ?? "");
    city = TextEditingController(text: a?.city ?? "");
    state = TextEditingController(text: a?.state ?? "");
    pincode = TextEditingController(text: a?.pincode ?? "");
    isDefault = a?.isDefault ?? false;
  }

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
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

    InputDecoration deco(String label) => InputDecoration(labelText: label);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Container(
        width: 640,
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text(widget.initial == null ? "Add address" : "Edit address",
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                const Spacer(),
                IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close_rounded)),
              ],
            ),
            const SizedBox(height: 10),

            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                SizedBox(width: 300, child: TextField(controller: name, decoration: deco("Full name"))),
                SizedBox(width: 300, child: TextField(controller: phone, decoration: deco("Phone"))),
                SizedBox(width: 612, child: TextField(controller: line1, decoration: deco("Address line 1"))),
                SizedBox(width: 612, child: TextField(controller: line2, decoration: deco("Address line 2 (optional)"))),
                SizedBox(width: 200, child: TextField(controller: city, decoration: deco("City"))),
                SizedBox(width: 200, child: TextField(controller: state, decoration: deco("State"))),
                SizedBox(width: 200, child: TextField(controller: pincode, decoration: deco("Pincode"))),
              ],
            ),
            const SizedBox(height: 10),

            CheckboxListTile(
              value: isDefault,
              onChanged: (v) => setState(() => isDefault = v ?? false),
              title: const Text("Make this my default address"),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
            ),

            const SizedBox(height: 10),
            Row(
              children: [
                const Spacer(),
                OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
                const SizedBox(width: 10),
                FilledButton(
                  onPressed: () {
                    widget.onSave(
                      _Address(
                        name: name.text.trim(),
                        phone: phone.text.trim(),
                        line1: line1.text.trim(),
                        line2: line2.text.trim(),
                        city: city.text.trim(),
                        state: state.text.trim(),
                        pincode: pincode.text.trim(),
                        isDefault: isDefault,
                      ),
                    );
                    Navigator.pop(context);
                  },
                  child: const Text("Save"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
