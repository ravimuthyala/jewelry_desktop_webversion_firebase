import 'package:flutter/material.dart';

// ✅ Import the file where DesktopHeader + DesktopFooter actually exist.
// Change this path to your real file.
// Example: if they live in lib/web_app.dart use:
import '../../web_app.dart';

class AuthShell extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;

  const AuthShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      backgroundColor: cs.surface,
      body: Column(
        children: [
          const DesktopHeader(),

          // ✅ Body scrolls, footer never overlaps
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Centered page content area
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1100),
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: Container(
                          padding: const EdgeInsets.all(22),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(28),
                            color: cs.surfaceContainerHighest.withOpacity(0.55),
                            border: Border.all(color: cs.outlineVariant.withOpacity(0.55)),
                            boxShadow: const [
                              BoxShadow(
                                blurRadius: 26,
                                offset: Offset(0, 16),
                                color: Color(0x12000000),
                              )
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -0.4,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                subtitle,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: cs.onSurfaceVariant,
                                  height: 1.35,
                                ),
                              ),
                              const SizedBox(height: 18),

                              // ✅ Your Login/Register form widget goes here
                              child,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // ✅ Full width footer exactly like home page
                  const DesktopFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
