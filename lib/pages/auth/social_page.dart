import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SocialAuthRow extends StatelessWidget {
  final VoidCallback onGoogle;
  final VoidCallback onFacebook;
  final VoidCallback onPayPal;

  const SocialAuthRow({
    super.key,
    required this.onGoogle,
    required this.onFacebook,
    required this.onPayPal,
  });

  Widget _btn(BuildContext context, {required String label, required String asset, required VoidCallback onTap}) {
    final cs = Theme.of(context).colorScheme;

    return Expanded(
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          side: BorderSide(color: cs.outlineVariant.withOpacity(0.6)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          backgroundColor: cs.surface.withOpacity(0.65),
        ),
        onPressed: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(asset, width: 18, height: 18),
            const SizedBox(width: 10),
            Text(label),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(
        "Continue with",
        style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 12),
      Row(
        children: [
          _btn(context, label: "Google", asset: "assets/icons/google.svg", onTap: onGoogle),
          const SizedBox(width: 12),
          _btn(context, label: "Facebook", asset: "assets/icons/facebook.svg", onTap: onFacebook),
          const SizedBox(width: 12),
          _btn(context, label: "PayPal", asset: "assets/icons/paypal.svg", onTap: onPayPal),
        ],
      ),
    ]);
  }
}
