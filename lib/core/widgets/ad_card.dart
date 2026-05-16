import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';

/// Card surface used throughout the AD Pictures portal.
///
/// `accent: true` adds a subtle red wash + stronger red border, used for hero
/// cards (active order, amount due, etc.).
class AdCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool accent;
  final double radius;
  final VoidCallback? onTap;
  final BorderStyle borderStyle;

  const AdCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.accent = false,
    this.radius = AppSpacing.radiusXl,
    this.onTap,
    this.borderStyle = BorderStyle.solid,
  });

  @override
  Widget build(BuildContext context) {
    final card = DecoratedBox(
      decoration: BoxDecoration(
        gradient: accent
            ? LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 0.8],
                colors: [
                  Color(0x14E11D26), // 8% red
                  (Theme.of(context).cardTheme.color ??
                      Theme.of(context).colorScheme.surfaceContainerHighest),
                ],
              )
            : null,
        color: accent
            ? null
            : (Theme.of(context).cardTheme.color ??
                  Theme.of(context).colorScheme.surfaceContainerHighest),
        border: Border.all(
          color: accent
              ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.3)
              : AppColors.cardBorderSoft,
          width: 1,
          style: borderStyle,
        ),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Padding(padding: padding, child: child),
    );
    if (onTap == null) return card;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: card,
      ),
    );
  }
}
