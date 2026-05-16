import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum AdPillVariant { primary, outline, ghost, dark }

/// Pill-shaped CTA matching the AD Pictures design system.
///
/// Variants:
/// - primary: solid red with soft red glow shadow (default)
/// - outline: transparent with white hairline border
/// - ghost: red-tinted background with red text
/// - dark: glass-style for overlaying on imagery
class AdPillButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Widget? leading;
  final AdPillVariant variant;
  final bool fullWidth;
  final double height;
  final bool isLoading;

  const AdPillButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.leading,
    this.variant = AdPillVariant.primary,
    this.fullWidth = true,
    this.height = 52,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = _colorsFor(context, variant);
    final disabled = onPressed == null || isLoading;
    return Semantics(
      button: true,
      enabled: !disabled,
      label: label,
      child: Opacity(
        opacity: disabled ? 0.6 : 1.0,
        child: GestureDetector(
          onTap: disabled ? null : onPressed,
          child: Container(
            height: height,
            width: fullWidth ? double.infinity : null,
            padding: fullWidth
                ? EdgeInsets.zero
                : const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              color: colors.background,
              borderRadius: BorderRadius.circular(999),
              border: colors.border == null
                  ? null
                  : Border.all(color: colors.border!, width: 1),
              boxShadow: variant == AdPillVariant.primary && !disabled
                  ? [
                      BoxShadow(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.3),
                        blurRadius: 28,
                        offset: Offset(0, 12),
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: isLoading
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.4,
                        color: colors.foreground,
                      ),
                    )
                  : Row(
                      mainAxisSize: fullWidth
                          ? MainAxisSize.max
                          : MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (leading != null) ...[
                          leading!,
                          const SizedBox(width: 10),
                        ] else if (icon != null) ...[
                          Icon(icon, size: 16, color: colors.foreground),
                          const SizedBox(width: 10),
                        ],
                        Text(
                          label.toUpperCase(),
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2.16,
                            color: colors.foreground,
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

  _PillColors _colorsFor(BuildContext context, AdPillVariant v) {
    switch (v) {
      case AdPillVariant.primary:
        return _PillColors(
          background: Theme.of(context).colorScheme.primary,
          foreground: Colors.white,
        );
      case AdPillVariant.outline:
        return _PillColors(
          background: Colors.transparent,
          foreground: Colors.white,
          border: Theme.of(context).colorScheme.outlineVariant,
        );
      case AdPillVariant.ghost:
        return _PillColors(
          background: Theme.of(
            context,
          ).colorScheme.primary.withValues(alpha: 0.1),
          foreground: Theme.of(context).colorScheme.primary,
          border: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
        );
      case AdPillVariant.dark:
        return _PillColors(
          background: Colors.black.withValues(alpha: 0.6),
          foreground: Colors.white,
          border: Colors.white.withValues(alpha: 0.15),
        );
    }
  }
}

class _PillColors {
  final Color background;
  final Color foreground;
  final Color? border;
  const _PillColors({
    required this.background,
    required this.foreground,
    this.border,
  });
}
