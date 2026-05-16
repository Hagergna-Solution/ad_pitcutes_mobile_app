import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../../core/widgets/ad_cached_image.dart';
import '../../../../core/widgets/ad_logo.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class ClientProfilePage extends ConsumerWidget {
  const ClientProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ── Header ────────────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 8,
                left: AppSpacing.md,
                right: AppSpacing.md,
                bottom: 4,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Account',
                    style: GoogleFonts.oswald(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: cs.onSurface,
                    ),
                  ),
                  Icon(
                    Icons.settings_outlined,
                    color: cs.onSurfaceVariant,
                    size: 22,
                  ),
                ],
              ),
            ),
          ),

          // ── Avatar row ────────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                12,
                AppSpacing.md,
                0,
              ),
              child: Row(
                children: [
                  // Avatar with gradient ring
                  SizedBox(
                    width: 76,
                    height: 76,
                    child: Stack(
                      children: [
                        Container(
                          width: 76,
                          height: 76,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: SweepGradient(
                              colors: [
                                Theme.of(context).colorScheme.primary,
                                AppColors.flameWarm,
                                AppColors.flameEnd,
                                Theme.of(context).colorScheme.primary,
                              ],
                            ),
                          ),
                          padding: const EdgeInsets.all(3),
                          child: ClipOval(
                            child: AdCachedImage(
                              url:
                                  'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200',
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              shape: BoxShape.circle,
                              border: Border.all(color: cs.surface, width: 2),
                            ),
                            child: const Icon(
                              Icons.edit,
                              color: Colors.white,
                              size: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sara K.',
                          style: GoogleFonts.inter(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: cs.onSurface,
                          ),
                        ),
                        Text(
                          'sara.k@example.com',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 6),
                        // VIP badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(
                              context,
                            ).colorScheme.primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.auto_awesome,
                                color: Theme.of(context).colorScheme.primary,
                                size: 10,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                'VIP CLIENT',
                                style: GoogleFonts.inter(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.5,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Stats ─────────────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                20,
                AppSpacing.md,
                0,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _StatCard(label: 'BOOKINGS', value: '6'),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatCard(
                      label: 'INVESTED',
                      value: '142.5k',
                      suffix: ' ETB',
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Settings groups ───────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Account group
                  _SettingsGroup(
                    title: 'Account',
                    items: [
                      _SettingsTile(
                        icon: Icons.person_outline,
                        iconBgColor: AppColors.tileBlue,
                        title: 'Personal Info',
                        onTap: () {},
                      ),
                      _SettingsTile(
                        icon: Icons.credit_card_outlined,
                        iconBgColor: AppColors.tileGreen,
                        title: 'Payment Methods',
                        detail: '2',
                        onTap: () {},
                      ),
                      _SettingsTile(
                        icon: Icons.description_outlined,
                        iconBgColor: AppColors.tilePurple,
                        title: 'Agreements',
                        detail: '3 signed',
                        onTap: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Preferences group
                  _SettingsGroup(
                    title: 'Preferences',
                    items: [
                      _SettingsTile(
                        icon: Icons.notifications_outlined,
                        iconBgColor: AppColors.tileOrange,
                        title: 'Notifications',
                        detail: 'On',
                        onTap: () => context.push(RouteNames.notifications),
                      ),
                      _ThemeToggleTile(
                        themeMode: themeMode,
                        onTap: () =>
                            ref.read(themeModeProvider.notifier).toggle(),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // My Data group
                  _SettingsGroup(
                    title: 'My Data',
                    items: [
                      _SettingsTile(
                        icon: Icons.download_outlined,
                        iconBgColor: AppColors.tileBlue,
                        title: 'Download Gallery',
                        onTap: () {},
                      ),
                      _SettingsTile(
                        icon: Icons.delete_outline,
                        iconBgColor: AppColors.statusRed,
                        title: 'Delete Account',
                        isDanger: true,
                        onTap: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),

                  // Sign out
                  GestureDetector(
                    onTap: () => ref.read(authProvider.notifier).logout(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.statusRed.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusMd,
                        ),
                        border: Border.all(
                          color: AppColors.statusRed.withValues(alpha: 0.20),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.logout,
                            color: AppColors.statusRed,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Sign Out',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.statusRed,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Logo + version footer
                  Center(child: const AdLogo(width: 88)),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      'v1.0 · BUILD 0426',
                      style: GoogleFonts.inter(
                        fontSize: 9,
                        letterSpacing: 2.0,
                        color: cs.onSurfaceVariant.withValues(alpha: 0.45),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.bottomNavPadding),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Stat card ────────────────────────────────────────────────────────────────

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String? suffix;

  const _StatCard({required this.label, required this.value, this.suffix});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: cs.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 2.2,
              color: cs.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: GoogleFonts.oswald(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              if (suffix != null)
                Text(
                  suffix!,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: cs.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Settings group ───────────────────────────────────────────────────────────

class _SettingsGroup extends StatelessWidget {
  final String title;
  final List<Widget> items;

  const _SettingsGroup({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Container(
          decoration: BoxDecoration(
            color: cs.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            border: Border.all(color: cs.outlineVariant),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: List.generate(items.length, (i) {
              return Column(
                children: [
                  items[i],
                  if (i < items.length - 1)
                    Divider(height: 1, indent: 52, color: cs.outlineVariant),
                ],
              );
            }),
          ),
        ),
      ],
    );
  }
}

// ─── Settings tile ────────────────────────────────────────────────────────────

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconBgColor;
  final String title;
  final String? detail;
  final bool isDanger;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.iconBgColor,
    required this.title,
    required this.onTap,
    this.detail,
    this.isDanger = false,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: iconBgColor,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Icon(icon, color: Colors.white, size: 17),
      ),
      title: Text(
        title,
        style: GoogleFonts.inter(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: isDanger ? AppColors.statusRed : cs.onSurface,
        ),
      ),
      trailing: detail != null
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  detail!,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: cs.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(Icons.chevron_right, color: cs.onSurfaceVariant, size: 18),
              ],
            )
          : Icon(Icons.chevron_right, color: cs.onSurfaceVariant, size: 18),
    );
  }
}

// ─── Theme toggle tile ────────────────────────────────────────────────────────

class _ThemeToggleTile extends StatelessWidget {
  final ThemeMode themeMode;
  final VoidCallback onTap;

  const _ThemeToggleTile({required this.themeMode, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = themeMode == ThemeMode.dark;
    final isSystem = themeMode == ThemeMode.system;

    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: AppColors.tilePurple,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Icon(
          isSystem
              ? Icons.settings_system_daydream_outlined
              : isDark
              ? Icons.dark_mode_outlined
              : Icons.light_mode_outlined,
          color: Colors.white,
          size: 17,
        ),
      ),
      title: Text(
        isSystem
            ? 'System Theme'
            : isDark
            ? 'Dark Mode'
            : 'Light Mode',
        style: GoogleFonts.inter(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: cs.onSurface,
        ),
      ),
      trailing: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 40,
          height: 22,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(99),
            color: isDark
                ? Theme.of(context).colorScheme.primary
                : isSystem
                ? AppColors.tilePurple
                : cs.outline.withValues(alpha: 0.4),
          ),
          padding: const EdgeInsets.all(2),
          child: AnimatedAlign(
            duration: const Duration(milliseconds: 200),
            alignment: isDark || isSystem
                ? Alignment.centerRight
                : Alignment.centerLeft,
            child: Container(
              width: 18,
              height: 18,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
