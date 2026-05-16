import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ─── DESIGN SYSTEM v2 — AD Pictures (Claude design) ─────────────────────
  // Exact tokens from the new mobile design spec. Use these for any new UI.

  // Brand accent (red)
  static const Color accent = Color(0xFFE11D26);
  static const Color accentSoft = Color(0x1AE11D26); // 10%
  static const Color accentGlow = Color(0x4DE11D26); // 30%
  static const Color accentBorder = Color(0x29E11D26); // 16%
  static const Color accentBorderStrong = Color(0x4DE11D26); // 30%

  // Dark backgrounds
  static const Color bgDeep = Color(0xFF0A0808);
  static const Color bgSoft = Color(0xFF15100F);
  static const Color cardSolid = Color(0xFF1A1212);
  // Card uses translucent overlay over bgDeep:
  static const Color cardOverlay = Color(0xD91C1414); // rgba(28,20,20,0.85)

  // Hairlines / borders
  static const Color cardBorderSoft = Color(0x0FFFFFFF); // 6% white
  static const Color hairline = Color(0x12FFFFFF); // 7% white
  static const Color faint = Color(0x1AFFFFFF); // 10% white

  // Text on dark
  static const Color ink = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFFEBE5E3);
  static const Color textMute = Color(0x8CFFFFFF); // 55%
  static const Color textDim = Color(0x59FFFFFF); // 35%

  // Status palette
  static const Color statusEditing = Color(0xFF8158E3);
  static const Color statusEditingFg = Color(0xFFB79EF5);
  static const Color statusProgress = Color(0xFFF39329);
  static const Color statusProgressFg = Color(0xFFF8B763);
  static const Color statusComplete = Color(0xFF1FA66B);
  static const Color statusCompleteFg = Color(0xFF5BD498);
  static const Color statusAwaiting = Color(0xFFE11D26);
  static const Color statusAwaitingFg = Color(0xFFFF7178);

  // Tile colors (used on dashboard quick-actions)
  static const Color tileBlue = Color(0xFF3D7CFF);
  static const Color tileGreen = Color(0xFF1FA66B);
  static const Color tileOrange = Color(0xFFF39329);
  static const Color tilePurple = Color(0xFF8158E3);
  static const Color tilePink = Color(0xFFD946EF);

  // Flame gradient stops (progress bars, rings)
  static const Color flameStart = Color(0xFFB7141C);
  static const Color flameMid = Color(0xFFE11D26);
  static const Color flameWarm = Color(0xFFF97316);
  static const Color flameEnd = Color(0xFFFACC15);

  // ─── BRAND — Black · White · Red (AD Pictures logo) ─────────────────────

  // Primary red — exact vivid red from the "PICTURES" wordmark
  static const Color brandRed = Color(0xFFE8151B);

  // ─── LIGHT THEME ─────────────────────────────────────────────────────────

  // Primary CTA: Deep red — better contrast on white backgrounds
  static const Color primary = Color(0xFFC01015);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFFFD6D7);
  static const Color onPrimaryContainer = Color(0xFF4A0003);

  // M3 primary slot (used as seed for chips, tabs, focus rings)
  static const Color purple = Color(0xFFC01015);
  static const Color onPurple = Color(0xFFFFFFFF);
  static const Color purpleContainer = Color(0xFFE53935);
  static const Color onPurpleContainer = Color(0xFFFFD6D7);

  // Secondary — neutral charcoal
  static const Color secondary = Color(0xFF5A5A5A);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFE5E5E5);
  static const Color onSecondaryContainer = Color(0xFF2A2A2A);

  // Tertiary — muted red/rose for accent surfaces
  static const Color tertiary = Color(0xFF8B1A1A);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFFFFCCCC);
  static const Color onTertiaryContainer = Color(0xFF500007);

  // Backgrounds — clean white
  static const Color background = Color(0xFFF7F7F7);
  static const Color backgroundLight = Color(0xFFF7F7F7);
  static const Color surface = Color(0xFFFFFFFF);

  // Surface containers
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF5F5F5);
  static const Color surfaceContainer = Color(0xFFEEEEEE);
  static const Color surfaceContainerHigh = Color(0xFFE6E6E6);
  static const Color surfaceContainerHighest = Color(0xFFDDDDDD);
  static const Color surfaceVariant = Color(0xFFE0E0E0);
  static const Color surfaceDim = Color(0xFFD4D4D4);
  static const Color surfaceBright = Color(0xFFFFFFFF);

  // Text — dark on light
  static const Color onSurface = Color(0xFF0D0D0D);
  static const Color onSurfaceVariant = Color(0xFF505050);
  static const Color inverseSurface = Color(0xFF1A1A1A);
  static const Color inverseOnSurface = Color(0xFFF5F5F5);

  // Borders
  static const Color outline = Color(0xFF808080);
  static const Color outlineVariant = Color(0xFFD8D8D8);
  static const Color cardBorder = Color(0xFFEAEAEA);

  // Nav bar — pure black matching logo bg
  static const Color navBar = Color(0xFF0D0D0D);
  static const Color navBarBorder = Color(0xFF1A1A1A);

  // Input field background
  static const Color inputFill = Color(0xFFF0F0F0);

  // Error
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);

  // Status badges
  static const Color statusGreen = Color(0xFF2E7D32);
  static const Color statusGreenBg = Color(0xFFE8F5E9);
  static const Color statusOrange = Color(0xFFE65100);
  static const Color statusOrangeBg = Color(0xFFFFF3E0);
  static const Color statusRed = Color(0xFFBA1A1A);
  static const Color statusRedBg = Color(0xFFFFDAD6);

  // Opacity helpers
  static const Color primaryContainer5 = Color(0x0DC01015); // 5%  red
  static const Color primaryContainer20 = Color(0x33C01015); // 20% red

  // Card shadow — subtle red glow
  static const List<BoxShadow> cardGlowShadow = [
    BoxShadow(
      color: Color(0x14E8151B), // 8% red glow
      blurRadius: 20,
      offset: Offset(0, 4),
    ),
  ];

  // ─── DARK THEME — Obsidian Black + Red ───────────────────────────────────

  // Background family — pure-black family matching logo background
  static const Color backgroundDark = Color(0xFF0D0D0D);
  static const Color surfaceContainerDark = Color(0xFF141414);
  static const Color surfaceVariantDark = Color(0xFF1C1C1C);
  static const Color surfaceContainerHighestDark = Color(0xFF252525);
  static const Color surfaceContainerLowestDark = Color(0xFF070707);
  static const Color surfaceDimDark = Color(0xFF0A0A0A);

  // Primary accent — vivid red on dark (from logo)
  static const Color primaryGold = Color(
    0xFFE8151B,
  ); // name kept for compatibility
  static const Color onPrimaryGold = Color(
    0xFFFFFFFF,
  ); // white (was dark brown)

  // Text on dark
  static const Color onSurfaceDark = Color(0xFFF0F0F0); // near-white
  static const Color onSurfaceVariantDark = Color(0xFF9A9A9A); // medium grey

  // Borders — red-tinted or neutral dark
  static const Color outlineVariantDark = Color(0x33E8151B); // 20% red
  static const Color outlineDark = Color(0xFF484848);

  // Secondary accent — lighter red/coral for supporting roles
  static const Color secondaryGold = Color(0xFFFF6B70); // light coral-red
  static const Color secondaryContainerDark = Color(
    0xFF3D0000,
  ); // deep blood red

  // Misc kept for compatibility
  static const Color navyAccent = Color(0xFF1A1C2C);
  static const Color annotationBlue = Color(0xFF3B82F6);
}
