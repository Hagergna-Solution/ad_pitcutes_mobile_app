import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';

class OAuthButtonsRow extends StatelessWidget {
  final VoidCallback? onGoogle;
  final VoidCallback? onApple;

  const OAuthButtonsRow({super.key, this.onGoogle, this.onApple});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _OAuthButton(
            label: 'Google',
            iconPath: 'assets/icons/google_logo.svg',
            onPressed: onGoogle,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _OAuthButton(
            label: 'Apple',
            iconPath: 'assets/icons/apple_logo.svg',
            onPressed: onApple,
          ),
        ),
      ],
    );
  }
}

class _OAuthButton extends StatelessWidget {
  final String label;
  final String iconPath;
  final VoidCallback? onPressed;

  const _OAuthButton({
    required this.label,
    required this.iconPath,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        side: const BorderSide(color: AppColors.outlineVariant),
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(iconPath, width: 18, height: 18),
          const SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
