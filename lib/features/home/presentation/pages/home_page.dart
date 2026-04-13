import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/widgets/ad_cached_image.dart';
import '../../../../core/widgets/section_header.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App bar
          SliverAppBar(
            floating: true,
            backgroundColor: Theme.of(context).colorScheme.surface,
            surfaceTintColor: Colors.transparent,
            leading: IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {},
            ),
            title: Text(
              'ADPICTURES',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: AppColors.primary,
                letterSpacing: 3.0,
              ),
            ),
            centerTitle: true,
            actions: [
              IconButton(
                icon: Badge(
                  smallSize: 8,
                  backgroundColor: AppColors.primary,
                  child: const Icon(Icons.notifications_outlined),
                ),
                onPressed: () => context.push(RouteNames.notifications),
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero banner
                _HeroBanner(),
                const SizedBox(height: AppSpacing.lg),

                // Quick actions
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: _QuickActionRow(),
                ),
                const SizedBox(height: AppSpacing.lg),

                // Editorial feed
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: SectionHeader(
                    title: 'The Editorial Feed',
                    actionLabel: 'See all',
                    onAction: () {},
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                _EditorialFeed(),
                const SizedBox(height: AppSpacing.lg),

                // Portfolio grid
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: SectionHeader(
                    title: 'Our Portfolio',
                    actionLabel: 'See all',
                    onAction: () {},
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                _PortfolioGrid(),
                const SizedBox(height: AppSpacing.lg),

                // Quality section
                _QualitySection(),
                const SizedBox(height: AppSpacing.bottomNavPadding),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: AdCachedImage(
            url: 'https://images.unsplash.com/photo-1519741497674-611481863552?w=800',
          ),
        ),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  AppColors.backgroundDark.withValues(alpha: 0.85),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: AppSpacing.lg,
          left: AppSpacing.md,
          right: AppSpacing.md,
          child: Text(
            'Elevating the Art of\nVisual Storytelling',
            style: GoogleFonts.inter(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              height: 1.2,
            ),
          ),
        ),
      ],
    );
  }
}

class _QuickActionRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _ActionCard(
          icon: Icons.calendar_today_outlined,
          label: 'Book a Shoot',
          onTap: () => context.go(RouteNames.bookings),
        ),
        const SizedBox(width: AppSpacing.sm),
        _ActionCard(
          icon: Icons.photo_library_outlined,
          label: 'View Gallery',
          onTap: () => context.go(RouteNames.gallery),
        ),
        const SizedBox(width: AppSpacing.sm),
        _ActionCard(
          icon: Icons.chat_outlined,
          label: 'Contact',
          onTap: () {},
        ),
      ],
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.primaryContainer5,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: Column(
            children: [
              Icon(icon, color: AppColors.primary, size: 22),
              const SizedBox(height: 6),
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditorialFeed extends StatelessWidget {
  static const _items = [
    ('Behind the Lens', 'Wedding Photography', 'https://images.unsplash.com/photo-1606216794074-735e91aa2c92?w=400'),
    ('Studio Stories', 'Commercial & Brand', 'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=400'),
    ('Portrait Diaries', 'Signature Portrait', 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        itemCount: _items.length,
        separatorBuilder: (context, index) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          final item = _items[index];
          return SizedBox(
            width: 200,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  child: AdCachedImage(url: item.$3, height: 160),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.7),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: AppSpacing.sm,
                  left: AppSpacing.sm,
                  right: AppSpacing.sm,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.$2.toUpperCase(),
                        style: GoogleFonts.inter(
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                          letterSpacing: 1.2,
                        ),
                      ),
                      Text(
                        item.$1,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _PortfolioGrid extends StatelessWidget {
  static const _images = [
    'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=400',
    'https://images.unsplash.com/photo-1452457750107-be624b2d4c05?w=400',
    'https://images.unsplash.com/photo-1504703395950-b89145a5425b?w=400',
    'https://images.unsplash.com/photo-1492691527719-9d1e07e534b4?w=400',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: AppSpacing.sm,
          mainAxisSpacing: AppSpacing.sm,
          childAspectRatio: 4 / 5,
        ),
        itemCount: _images.length,
        itemBuilder: (context, index) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            child: AdCachedImage(url: _images[index]),
          );
        },
      ),
    );
  }
}

class _QualitySection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primaryContainer5,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        children: [
          Text(
            'The Distinction of Quality',
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _QualityItem(icon: Icons.star_outline, label: 'Premium\nQuality'),
              _QualityItem(icon: Icons.timer_outlined, label: 'Fast\nDelivery'),
              _QualityItem(icon: Icons.verified_outlined, label: 'Certified\nPros'),
            ],
          ),
        ],
      ),
    );
  }
}

class _QualityItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _QualityItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.primaryContainer20,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppColors.primary, size: 22),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurface,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
