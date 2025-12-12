import 'package:flutter/material.dart';
import 'site_chrome.dart'; // contains SiteHeader + SiteFooter

class PageShell extends StatelessWidget {
  const PageShell({
    super.key,
    required this.child,
    this.maxWidth = 1600,
    this.padding = const EdgeInsets.fromLTRB(24, 20, 24, 24),
    this.scroll = true,
    this.showFooter = true,
    this.backgroundColor,
  });

  final Widget child;

  final double maxWidth;
  final EdgeInsets padding;
  final bool scroll;
  final bool showFooter;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    final content = Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: padding,
          child: child,
        ),
      ),
    );

    return Scaffold(
      backgroundColor: backgroundColor ?? cs.surface,
      body: SafeArea(
        child: Column(
          children: [
            const SiteHeader(),
            Expanded(
              child: scroll
                  ? SingleChildScrollView(child: content)
                  : content,
            ),
            if (showFooter) const SiteFooter(),
          ],
        ),
      ),
    );
  }
}
