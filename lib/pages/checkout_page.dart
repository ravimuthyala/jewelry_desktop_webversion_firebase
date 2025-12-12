import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/cart_store.dart';
import '../state/address_store.dart';
import '../models/address.dart';
import 'widgets/site_chrome.dart';
import 'package:jewelry_desktop/web_app.dart'; // for WebHomePage
import 'package:url_launcher/url_launcher.dart'; // for PayPal stub
import '../state/order_store.dart';

enum PaymentMethod {
  card,
  paypal,
  // applePay, // 🔒 keep for mobile app later
}

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  // Contact
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();

  // Shipping (form fallback)
  final _line1 = TextEditingController();
  final _line2 = TextEditingController();
  final _city = TextEditingController();
  final _state = TextEditingController();
  final _pincode = TextEditingController();

  // Payment
  PaymentMethod _method = PaymentMethod.card;

  // Card fields
  final _cardName = TextEditingController();
  final _cardNumber = TextEditingController();
  final _cardExp = TextEditingController();
  final _cardCvv = TextEditingController();

  // PayPal field
  final _paypalEmail = TextEditingController();

  // UI state
  bool _editingSavedAddress = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _line1.dispose();
    _line2.dispose();
    _city.dispose();
    _state.dispose();
    _pincode.dispose();
    _cardName.dispose();
    _cardNumber.dispose();
    _cardExp.dispose();
    _cardCvv.dispose();
    _paypalEmail.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    final cart = context.watch<CartStore>();
    final addressStore = context.watch<AddressStore>();
    final saved = addressStore.defaultAddress;

    // pricing
    final itemTotal = cart.subtotal;
    final shipping = itemTotal >= 999 ? 0 : 79;
    final tax = ((itemTotal + shipping) * 0.05).round(); // 5% example
    final total = itemTotal + shipping + tax;

    // if we have a saved default address and not editing, show compact card
    final showSavedAddressCard = saved != null && !_editingSavedAddress;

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
                        Text(
                          "Checkout",
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 12),

                        LayoutBuilder(
                          builder: (context, c) {
                            final stacked = c.maxWidth < 980;

                            // LEFT COLUMN
                            final left = Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Contact
                                _SectionCard(
                                  title: "Contact",
                                  child: Column(
                                    children: [
                                      _FieldRow(
                                      children: [
                                        _TextField(
                                          label: "Name",
                                          controller: _name,
                                          requiredField: true,
                                        ),
                                        _TextField(
                                          label: "Phone",
                                          controller: _phone,
                                          keyboardType: TextInputType.phone,
                                          requiredField: true,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    _TextField(
                                      label: "Email ID",
                                      controller: _email,
                                      keyboardType: TextInputType.emailAddress,
                                      requiredField: true,
                                    ),  
                                  ]
                                ),
                                 ),
                                const SizedBox(height: 14),
                                // Shipping: saved default OR full form
                                if (showSavedAddressCard)
                                  _SectionCard(
                                    title: "Shipping Address",
                                    trailing: TextButton.icon(
                                      onPressed: () => setState(() => _editingSavedAddress = true),
                                      icon: const Icon(Icons.edit_outlined, size: 18),
                                      label: const Text("Edit"),
                                    ),
                                    child: _SavedAddressView(address: saved),
                                  )
                                else
                                  _SectionCard(
                                    title: "Shipping Address",
                                    trailing: (saved != null)
                                        ? TextButton.icon(
                                            onPressed: () => setState(() => _editingSavedAddress = false),
                                            icon: const Icon(Icons.check_circle_outline, size: 18),
                                            label: const Text("Use saved"),
                                          )
                                        : null,
                                    child: Column(
                                      children: [
                                        _TextField(
                                          label: "Address Line 1",
                                          controller: _line1,
                                          requiredField: true,
                                        ),
                                        const SizedBox(height: 12),
                                        _TextField(
                                          label: "Address Line 2 (optional)",
                                          controller: _line2,
                                          requiredField: false,
                                        ),
                                        const SizedBox(height: 12),
                                        _FieldRow(
                                          children: [
                                            _TextField(
                                              label: "City",
                                              controller: _city,
                                              requiredField: true,
                                            ),
                                            _TextField(
                                              label: "State",
                                              controller: _state,
                                              requiredField: true,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        _TextField(
                                          label: "Pincode",
                                          controller: _pincode,
                                          keyboardType: TextInputType.number,
                                          requiredField: true,
                                        ),
                                        const SizedBox(height: 12),
                                        Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            saved == null
                                                ? "No delivery address found in your profile. Please enter a shipping address."
                                                : "Editing shipping address for this order.",
                                            style: theme.textTheme.bodySmall?.copyWith(
                                              color: cs.onSurfaceVariant,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                const SizedBox(height: 14),

                                // Payment
                                _SectionCard(
                                  title: "Payment Method",
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Wrap(
                                        spacing: 10,
                                        runSpacing: 10,
                                        children: [
                                          _PayChip(
                                            active: _method == PaymentMethod.card,
                                            label: "Credit Card",
                                            icon: Icons.credit_card,
                                            onTap: () => setState(
                                              () => _method = PaymentMethod.card,
                                            ),
                                          ),
                                          _PayChip(
                                            active: _method == PaymentMethod.paypal,
                                            label: "PayPal",
                                            icon: Icons.account_balance_wallet_outlined,
                                            onTap: () => setState(
                                              () => _method = PaymentMethod.paypal,
                                            ),
                                          ),
                                          // 🔒 Apple Pay kept for later (mobile)
                                          /*
                                          _PayChip(
                                            active: _method == PaymentMethod.applePay,
                                            label: "Apple Pay",
                                            icon: Icons.apple,
                                            onTap: () => setState(
                                              () => _method = PaymentMethod.applePay,
                                            ),
                                          ),
                                          */
                                        ],
                                      ),
                                      const SizedBox(height: 12),

                                     if (_method == PaymentMethod.card) ...[
                                      _TextField(
                                        label: "Name on card",
                                        controller: _cardName,
                                        requiredField: true,
                                      ),
                                      const SizedBox(height: 12),
                                      _TextField(
                                        label: "Card number",
                                        controller: _cardNumber,
                                        keyboardType: TextInputType.number,
                                        requiredField: true,
                                      ),
                                      const SizedBox(height: 12),
                                      _FieldRow(
                                        children: [
                                          _TextField(
                                            label: "Expiry (MM/YY)",
                                            controller: _cardExp,
                                            requiredField: true,
                                          ),
                                          _TextField(
                                            label: "CVV",
                                            controller: _cardCvv,
                                            keyboardType: TextInputType.number,
                                            obscureText: true,
                                            requiredField: true,
                                          ),
                                        ],
                                      ),
                                    ],

                                      if (_method == PaymentMethod.paypal) ...[
                                        _TextField(
                                          label: "PayPal email",
                                          controller: _paypalEmail,
                                          keyboardType: TextInputType.emailAddress,
                                          requiredField: true,
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          "You’ll be redirected to PayPal after placing the order.",
                                          style: theme.textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                                        ),
                                      ],

                                      // if (_method == PaymentMethod.applePay) ...[
                                      //   Text(
                                      //     "Apple Pay will open a confirmation sheet on supported devices.",
                                      //     style: theme.textTheme.bodySmall?.copyWith(
                                      //       color: cs.onSurfaceVariant,
                                      //     ),
                                      //   ),
                                      // ],
                                    ],
                                  ),
                                ),
                              ],
                            );

                            // RIGHT COLUMN – Order summary
                            final right = _SectionCard(
                              title: "Order Summary",
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (cart.items.isEmpty)
                                    Text(
                                      "Your cart is empty.",
                                      style: theme.textTheme.bodyMedium,
                                    )
                                  else ...[
                                    for (final line in cart.items) ...[
                                      _SummaryLine(
                                        title: "${line.product.title} ×${line.qty}",
                                        trailing:
                                            "₹${line.product.price * line.qty}",
                                        subtitle: [
                                          if (line.finish != null &&
                                              line.finish!.isNotEmpty)
                                            "Finish: ${line.finish}",
                                          if (line.size != null &&
                                              line.size!.isNotEmpty)
                                            "Size: ${line.size}",
                                        ].join(" • "),
                                      ),
                                      const SizedBox(height: 10),
                                    ],
                                  ],
                                  Divider(color: cs.outlineVariant.withOpacity(0.6)),
                                  const SizedBox(height: 10),

                                  _KV("Item Total", "₹$itemTotal"),
                                  const SizedBox(height: 6),
                                  _KV("Shipping", shipping == 0 ? "Free" : "₹$shipping"),
                                  const SizedBox(height: 6),
                                  _KV("Tax", "₹$tax"),

                                  const SizedBox(height: 10),
                                  Divider(color: cs.outlineVariant.withOpacity(0.6)),
                                  const SizedBox(height: 10),

                                  _KV("Total", "₹$total", strong: true),

                                  const SizedBox(height: 14),
                                  SizedBox(
                                    width: double.infinity,
                                    height: 52,
                                    child: FilledButton(
                                      onPressed: cart.items.isEmpty
                                          ? null
                                          : () async {
                                              final shippingAddr = _resolveShippingAddress(saved);
                                              final error = _validate(shippingAddr);
                                              if (error != null) {
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  SnackBar(content: Text(error)),
                                                );
                                                return;
                                              }

                                              // If PayPal, simulate external redirect & result
                                              if (_method == PaymentMethod.paypal) {
                                                final success = await _simulatePaypalFlow(total);
                                                if (!success) {
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    const SnackBar(
                                                      content: Text("Payment unsuccessful. Please try again."),
                                                    ),
                                                  );
                                                  // stay on checkout page
                                                  return;
                                                }
                                              }

                                              // Build order object
                                              final order = Order(
                                                id: DateTime.now().millisecondsSinceEpoch.toString(),
                                                createdAt: DateTime.now(),
                                                lines: List.of(cart.items),
                                                itemTotal: itemTotal,
                                                shipping: shipping,
                                                tax: tax,
                                                total: total,
                                                paymentMethod: _method.name,     // "card" / "paypal"
                                                status: "Completed",             // 👈 will show under Completed filter
                                                shippingAddress: shippingAddr,
                                              );

                                              await context.read<OrderStore>().addOrder(order);

                                              ScaffoldMessenger.of(context).showSnackBar(
                                                const SnackBar(content: Text("Order placed successfully ✨")),
                                              );

                                              context.read<CartStore>().clear();

                                              // Go to home page after success
                                              if (!mounted) return;
                                              Navigator.of(context).pushAndRemoveUntil(
                                                MaterialPageRoute(builder: (_) => const WebHomePage()),
                                                (route) => false,
                                              );
                                            },

                                      child: const Text("Place Order"),
                                    ),
                                  ),
                                ],
                              ),
                            );

                            if (stacked) {
                              return Column(
                                children: [
                                  left,
                                  const SizedBox(height: 14),
                                  right,
                                ],
                              );
                            }

                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(flex: 6, child: left),
                                const SizedBox(width: 16),
                                Expanded(flex: 4, child: right),
                              ],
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
Future<bool> _simulatePaypalFlow(int amount) async {
  // 🔹 In REAL implementation, you would:
  //  1. Create PayPal order on your backend
  //  2. Get approval URL
  //  3. Launch URL & handle redirect success/fail
  //
  // For now we just launch PayPal homepage and
  // pretend the payment succeeded.

  final uri = Uri.parse("https://www.paypal.com/");
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  // TODO: replace with real success/failure check from PayPal callback
  // For now, treat as successful:
  return true;
}

  Address _resolveShippingAddress(Address? saved) {
    // if saved exists and user didn't choose edit -> use saved
    if (saved != null && !_editingSavedAddress) return saved;

    // otherwise build from form controllers
    return Address(
      id: "checkout-temp",
      fullName: _name.text.trim(),
      phone: _phone.text.trim(),
      email: _email.text.trim(),
      line1: _line1.text.trim(),
      line2: _line2.text.trim(),
      city: _city.text.trim(),
      state: _state.text.trim(),
      pincode: _pincode.text.trim(),
      isDefault: false,
    );
  }

  String? _validate(Address shipping) {
    // Contact
    if (_name.text.trim().isEmpty) return "Please enter your name.";
    if (_phone.text.trim().length < 8) return "Please enter a valid phone number.";
    if (!_email.text.contains("@")) return "Please enter a valid email.";

    // Shipping address when editing/none saved
    if (_editingSavedAddress || context.read<AddressStore>().defaultAddress == null) {
      if (shipping.line1.isEmpty) return "Please enter Address Line 1.";
      if (shipping.city.isEmpty) return "Please enter City.";
      if (shipping.state.isEmpty) return "Please enter State.";
      if (shipping.pincode.length < 5) return "Please enter a valid Pincode.";
    }

    // Payment
    if (_method == PaymentMethod.card) {
      if (_cardName.text.trim().isEmpty) {
        return "Please enter name on card.";
      }
      if (_cardNumber.text.replaceAll(" ", "").length < 12) {
        return "Please enter a valid card number.";
      }
      if (_cardExp.text.trim().isEmpty) {
        return "Please enter expiry (MM/YY).";
      }
      if (_cardCvv.text.trim().length < 3) {
        return "Please enter CVV.";
      }
    }

    if (_method == PaymentMethod.paypal) {
      if (!_paypalEmail.text.contains("@")) {
        return "Please enter PayPal email.";
      }
    }

    return null;
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? trailing;
  const _SectionCard({required this.title, required this.child, this.trailing});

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
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Spacer(),
              if (trailing != null) trailing!,
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _FieldRow extends StatelessWidget {
  final List<Widget> children;
  const _FieldRow({required this.children});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: children[0]),
        const SizedBox(width: 12),
        Expanded(child: children[1]),
      ],
    );
  }
}

class _TextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool requiredField;
  const _TextField({
    required this.label,
    required this.controller,
    this.keyboardType,
    this.obscureText = false,
    this.requiredField = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: requiredField ? "$label *" : label,
      ),
    );
  }
}

class _PayChip extends StatelessWidget {
  final bool active;
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  const _PayChip({
    required this.active,
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          color: active ? cs.primary.withOpacity(0.14) : Colors.white,
          border: Border.all(
            color: active
                ? cs.primary.withOpacity(0.55)
                : cs.outlineVariant.withOpacity(0.9),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18),
            const SizedBox(width: 8),
            Text(
              label,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SavedAddressView extends StatelessWidget {
  final Address address;
  const _SavedAddressView({required this.address});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          address.fullName,
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 4),
        Text(
          "${address.phone} • ${address.email}",
          style: TextStyle(color: cs.onSurfaceVariant),
        ),
        const SizedBox(height: 10),
        Text(address.line1),
        if (address.line2.trim().isNotEmpty) Text(address.line2),
        Text("${address.city}, ${address.state} - ${address.pincode}"),
        const SizedBox(height: 8),
        if (address.isDefault)
          Text(
            "Default delivery address",
            style: TextStyle(
              color: cs.primary,
              fontWeight: FontWeight.w800,
            ),
          ),
      ],
    );
  }
}

class _KV extends StatelessWidget {
  final String k;
  final String v;
  final bool strong;
  const _KV(this.k, this.v, {this.strong = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Text(
            k,
            style: strong
                ? theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                  )
                : null,
          ),
        ),
        Text(
          v,
          style: strong
              ? theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                )
              : null,
        ),
      ],
    );
  }
}

class _SummaryLine extends StatelessWidget {
  final String title;
  final String trailing;
  final String? subtitle;
  const _SummaryLine({
    required this.title,
    required this.trailing,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (subtitle != null && subtitle!.trim().isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  subtitle!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
        Text(
          trailing,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}
