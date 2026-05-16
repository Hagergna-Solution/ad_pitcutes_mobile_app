import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/widgets/ad_cached_image.dart';
import '../../../../core/widgets/shutter_arc_background.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class GuestHomePage extends ConsumerStatefulWidget {
  const GuestHomePage({super.key});

  @override
  ConsumerState<GuestHomePage> createState() => _GuestHomePageState();
}

class _GuestHomePageState extends ConsumerState<GuestHomePage> {
  static const _whatsappNumber = '251927171730';
  bool _scrolled = false;

  Future<void> _openWhatsApp() async {
    final uri = Uri.parse('https://wa.me/$_whatsappNumber');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = ref.watch(authProvider).isAuthenticated;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          const ShutterArcBackground(),
          NotificationListener<ScrollUpdateNotification>(
            onNotification: (n) {
              final nowScrolled = n.metrics.pixels > 50;
              if (nowScrolled != _scrolled) {
                setState(() => _scrolled = nowScrolled);
              }
              return false;
            },
            child: CustomScrollView(
              slivers: [
                _GuestAppBar(
                  isScrolled: _scrolled,
                  onInquire: _openWhatsApp,
                  isLoggedIn: isLoggedIn,
                ),
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      _HeroSection(
                        onOrderNow: _openWhatsApp,
                        isLoggedIn: isLoggedIn,
                      ),
                      _StatsBar(),
                      _FeaturedWorksSection(),
                      _ServicesCarouselSection(onBook: _openWhatsApp),
                      _WhyChooseSection(),
                      _HowItWorksSection(),
                      _TestimonialsSection(),
                      _BookingCTASection(
                        onBook: _openWhatsApp,
                        isLoggedIn: isLoggedIn,
                      ),
                      _FooterSection(onInquire: _openWhatsApp),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── App Bar ─────────────────────────────────────────────────────────────────

class _GuestAppBar extends StatelessWidget {
  final VoidCallback onInquire;
  final bool isLoggedIn;
  final bool isScrolled;
  const _GuestAppBar({
    required this.onInquire,
    required this.isLoggedIn,
    required this.isScrolled,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      expandedHeight: 68,
      flexibleSpace: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: isScrolled
              ? Theme.of(
                  context,
                ).scaffoldBackgroundColor.withValues(alpha: 0.94)
              : Colors.transparent,
          border: Border(
            bottom: BorderSide(
              color: isScrolled
                  ? Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.14)
                  : Colors.transparent,
            ),
          ),
          boxShadow: isScrolled
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.50),
                    blurRadius: 20,
                  ),
                ]
              : [],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Row(
              children: [
                // ── Brand mark ──────────────────────────────────────────────
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).colorScheme.primary.withValues(
                      alpha: isScrolled ? 0.15 : 0.10,
                    ),
                    border: Border.all(
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: 0.40),
                      width: 1.2,
                    ),
                    boxShadow: isScrolled
                        ? []
                        : [
                            BoxShadow(
                              color: Theme.of(
                                context,
                              ).colorScheme.primary.withValues(alpha: 0.22),
                              blurRadius: 14,
                              spreadRadius: 1,
                            ),
                          ],
                  ),
                  child: Icon(
                    Icons.camera_alt,
                    color: Theme.of(context).colorScheme.primary,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),

                // ── Brand name ───────────────────────────────────────────────
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'AD ',
                            style: GoogleFonts.inter(
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                              color: Theme.of(context).colorScheme.onSurface,
                              letterSpacing: 2.0,
                              shadows: isScrolled
                                  ? []
                                  : [
                                      const Shadow(
                                        color: Colors.black54,
                                        blurRadius: 8,
                                      ),
                                    ],
                            ),
                          ),
                          TextSpan(
                            text: 'PICTURES',
                            style: GoogleFonts.inter(
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                              color: Theme.of(context).colorScheme.primary,
                              letterSpacing: 2.0,
                              shadows: isScrolled
                                  ? []
                                  : [
                                      const Shadow(
                                        color: Colors.black54,
                                        blurRadius: 8,
                                      ),
                                    ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      'THINK · IMAGINE · CREATE',
                      style: GoogleFonts.inter(
                        fontSize: 7.5,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.70),
                        letterSpacing: 1.8,
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                // ── Login / Portal button ────────────────────────────────────
                GestureDetector(
                  onTap: () => isLoggedIn
                      ? context.go(RouteNames.home)
                      : context.push(RouteNames.login),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isLoggedIn
                          ? Theme.of(
                              context,
                            ).colorScheme.primary.withValues(alpha: 0.15)
                          : Theme.of(
                              context,
                            ).colorScheme.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusFull,
                      ),
                      border: Border.all(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.40),
                        width: 1.0,
                      ),
                    ),
                    child: Text(
                      isLoggedIn ? 'MY PORTAL' : 'LOGIN',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.primary,
                        letterSpacing: 1.8,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Hero ─────────────────────────────────────────────────────────────────────

class _HeroSection extends StatelessWidget {
  final VoidCallback onOrderNow;
  final bool isLoggedIn;
  const _HeroSection({required this.onOrderNow, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return SizedBox(
      height: screenHeight * 0.70,
      child: Stack(
        fit: StackFit.expand,
        children: [
          AdCachedImage(
            url:
                'https://images.unsplash.com/photo-1519741497674-611481863552?w=1200',
            fit: BoxFit.cover,
          ),
          // Deep dim
          Container(
            color: Theme.of(
              context,
            ).scaffoldBackgroundColor.withValues(alpha: 0.60),
          ),
          // Bottom gradient
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.45, 1.0],
                  colors: [
                    Colors.transparent,
                    Theme.of(
                      context,
                    ).scaffoldBackgroundColor.withValues(alpha: 0.65),
                    Theme.of(context).scaffoldBackgroundColor,
                  ],
                ),
              ),
            ),
          ),
          // Gold radial spotlight
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 0.85,
                  colors: [
                    Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.10),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          // Content
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.lg,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Eyebrow
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.35),
                      ),
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusFull,
                      ),
                    ),
                    child: Text(
                      'ADDIS ABABA\'S FINEST STUDIO',
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.primary,
                        letterSpacing: 2.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Main headline
                  Text(
                    'WHERE EVERY\nCEREMONY BECOMES',
                    style: GoogleFonts.oswald(
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).colorScheme.onSurface,
                      letterSpacing: -0.18,
                      height: 0.96,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'TIMELESS.',
                    style: GoogleFonts.oswald(
                      fontSize: 40,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).colorScheme.primary,
                      letterSpacing: -0.2,
                      height: 1.05,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Weddings, graduations, concerts & corporate events —\ncaptured with precision and artistry.',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w300,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      height: 1.65,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  // CTA row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _HeroCTA(
                        label: 'BOOK NOW',
                        filled: true,
                        onTap: onOrderNow,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      _HeroCTA(
                        label: isLoggedIn ? 'MY PORTAL' : 'CLIENT LOGIN',
                        filled: false,
                        onTap: () => isLoggedIn
                            ? context.go(RouteNames.home)
                            : context.push(RouteNames.login),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroCTA extends StatelessWidget {
  final String label;
  final bool filled;
  final VoidCallback onTap;
  const _HeroCTA({
    required this.label,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
        decoration: BoxDecoration(
          color: filled
              ? Theme.of(context).colorScheme.primary
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: filled
              ? null
              : Border.all(
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: 0.45),
                ),
          boxShadow: filled
              ? [
                  BoxShadow(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.30),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: filled
                ? Theme.of(context).colorScheme.onPrimary
                : Theme.of(context).colorScheme.primary,
            letterSpacing: 2.0,
          ),
        ),
      ),
    );
  }
}

// ─── Stats Bar ───────────────────────────────────────────────────────────────

class _StatsBar extends StatelessWidget {
  static const _stats = [
    ('500+', 'Sessions'),
    ('4.9★', 'Rating'),
    ('100%', 'Guaranteed'),
    ('Addis\nAbaba', 'Studio'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Theme.of(
              context,
            ).colorScheme.primary.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: List.generate(_stats.length, (i) {
          final s = _stats[i];
          return Expanded(
            child: Column(
              children: [
                ShaderMask(
                  shaderCallback: (bounds) => LinearGradient(
                    colors: [
                      Theme.of(context).colorScheme.primary,
                      Color(0xFFE8D06A),
                    ],
                  ).createShader(bounds),
                  child: Text(
                    s.$1,
                    style: GoogleFonts.inter(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: -0.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  s.$2,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    letterSpacing: 1.2,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

// ─── Services Carousel ────────────────────────────────────────────────────────

class _ServicesCarouselSection extends StatelessWidget {
  final VoidCallback onBook;
  const _ServicesCarouselSection({required this.onBook});

  static const _services = [
    (
      id: 'weddings',
      label: 'WEDDINGS',
      sub: 'Full-day coverage\nfrom ETB 12,500',
      icon: Icons.favorite,
      url: 'https://images.unsplash.com/photo-1519741497674-611481863552?w=600',
    ),
    (
      id: 'graduation',
      label: 'GRADUATION',
      sub: 'Milestone sessions\nfrom ETB 4,500',
      icon: Icons.school,
      url: 'https://images.unsplash.com/photo-1523580494863-6f3031224c94?w=600',
    ),
    (
      id: 'concerts',
      label: 'CONCERTS',
      sub: 'Live event coverage\nfrom ETB 6,000',
      icon: Icons.music_note,
      url: 'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=600',
    ),
    (
      id: 'corporate',
      label: 'CORPORATE',
      sub: 'Business events\nfrom ETB 8,500',
      icon: Icons.business_center,
      url: 'https://images.unsplash.com/photo-1542744094-3a31f272c490?w=600',
    ),
    (
      id: 'portrait',
      label: 'PORTRAIT',
      sub: 'Studio & outdoor\nfrom ETB 3,800',
      icon: Icons.person,
      url: 'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=600',
    ),
    (
      id: 'fashion',
      label: 'FASHION',
      sub: 'Editorial & lookbook\nfrom ETB 9,800',
      icon: Icons.style,
      url: 'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=600',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, AppSpacing.xxl, 0, AppSpacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'OUR SERVICES',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.primary,
                        letterSpacing: 3.0,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'What We\nShoot Best',
                      style: GoogleFonts.inter(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: Theme.of(context).colorScheme.onSurface,
                        letterSpacing: -0.5,
                        height: 1.15,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: onBook,
                  child: Text(
                    'Book now →',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            height: 260,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              itemCount: _services.length,
              separatorBuilder: (context, _) =>
                  const SizedBox(width: AppSpacing.sm),
              itemBuilder: (context, index) {
                final s = _services[index];
                return _ServiceCard(
                  id: s.id,
                  label: s.label,
                  sub: s.sub,
                  icon: s.icon,
                  imageUrl: s.url,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final String id;
  final String label;
  final String sub;
  final IconData icon;
  final String imageUrl;

  const _ServiceCard({
    required this.id,
    required this.label,
    required this.sub,
    required this.icon,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/explore/$id'),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        child: SizedBox(
          width: 170,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AdCachedImage(url: imageUrl, fit: BoxFit.cover),
              // Gradient overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.0, 0.45, 1.0],
                    colors: [
                      Colors.transparent,
                      Theme.of(
                        context,
                      ).scaffoldBackgroundColor.withValues(alpha: 0.5),
                      Theme.of(
                        context,
                      ).scaffoldBackgroundColor.withValues(alpha: 0.92),
                    ],
                  ),
                ),
              ),
              // Icon badge top-right
              Positioned(
                top: AppSpacing.sm,
                right: AppSpacing.sm,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.18),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: 0.40),
                    ),
                  ),
                  child: Icon(
                    icon,
                    color: Theme.of(context).colorScheme.primary,
                    size: 16,
                  ),
                ),
              ),
              // Text at bottom
              Positioned(
                bottom: AppSpacing.md,
                left: AppSpacing.md,
                right: AppSpacing.md,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: Theme.of(context).colorScheme.onSurface,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      sub,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Featured Works ───────────────────────────────────────────────────────────

class _FeaturedWorksSection extends StatelessWidget {
  // Each entry: (url, serviceId, aspectRatio)
  static const _left = (
    url: 'https://images.unsplash.com/photo-1606216794074-735e91aa2c92?w=600',
    id: 'weddings',
  );
  static const _topRight = (
    url: 'https://images.unsplash.com/photo-1523580494863-6f3031224c94?w=600',
    id: 'graduation',
  );
  static const _bottomRight = (
    url: 'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=600',
    id: 'concerts',
  );
  static const _wide = (
    url: 'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=800',
    id: 'fashion',
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.xxl,
        AppSpacing.md,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            'FEATURED WORKS',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.primary,
              letterSpacing: 3.0,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Moments Worth\nRemembering.',
            style: GoogleFonts.oswald(
              fontSize: 28,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
              height: 1.05,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Editorial grid: tall left + two stacked right
          SizedBox(
            height: 300,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 5,
                  child: _FeaturedPhoto(url: _left.url, serviceId: _left.id),
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  flex: 4,
                  child: Column(
                    children: [
                      Expanded(
                        child: _FeaturedPhoto(
                          url: _topRight.url,
                          serviceId: _topRight.id,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Expanded(
                        child: _FeaturedPhoto(
                          url: _bottomRight.url,
                          serviceId: _bottomRight.id,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),

          // Full-width wide shot
          AspectRatio(
            aspectRatio: 16 / 7,
            child: _FeaturedPhoto(url: _wide.url, serviceId: _wide.id),
          ),
        ],
      ),
    );
  }
}

class _FeaturedPhoto extends StatelessWidget {
  final String url;
  final String serviceId;
  const _FeaturedPhoto({required this.url, required this.serviceId});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/explore/$serviceId'),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AdCachedImage(url: url, fit: BoxFit.cover),
            // Subtle corner vignette
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.6, 1.0],
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.30),
                    ],
                  ),
                ),
              ),
            ),
            // Tap hint icon
            Positioned(
              bottom: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: Icon(
                  Icons.open_in_new,
                  color: Theme.of(context).colorScheme.primary,
                  size: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Why Choose Us ────────────────────────────────────────────────────────────

class _WhyChooseSection extends StatelessWidget {
  static const _values = [
    (
      icon: Icons.camera_enhance_outlined,
      title: 'Pro-Grade Equipment',
      body:
          'Full-frame cameras, cinema lenses, and professional lighting rigs on every shoot.',
    ),
    (
      icon: Icons.speed_outlined,
      title: 'Fast Turnaround',
      body:
          'Preview gallery delivered within 48 hours. Final edits within 2 weeks.',
    ),
    (
      icon: Icons.palette_outlined,
      title: 'Expert Retouching',
      body:
          'Meticulous color grading and retouching that enhances without losing authenticity.',
    ),
    (
      icon: Icons.lock_outlined,
      title: 'Private Client Portal',
      body:
          'Review, approve, and download your gallery securely through our dedicated app.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.xxl,
        AppSpacing.md,
        AppSpacing.xxl,
      ),
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      child: Column(
        children: [
          // Section label
          Text(
            'WHY AD PICTURES',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.primary,
              letterSpacing: 3.0,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Crafted With\nIntention.',
            style: GoogleFonts.oswald(
              fontSize: 28,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
              height: 1.05,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            'We reject mediocrity at every step —\nfrom pre-shoot consultation to final delivery.',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xl),

          // 2×2 grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: AppSpacing.sm,
            crossAxisSpacing: AppSpacing.sm,
            childAspectRatio: 0.85,
            children: _values
                .map(
                  (v) => _ValueTile(icon: v.icon, title: v.title, body: v.body),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _ValueTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;

  const _ValueTile({
    required this.icon,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Theme.of(
              context,
            ).colorScheme.primary.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: Icon(
              icon,
              color: Theme.of(context).colorScheme.primary,
              size: 22,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.onSurface,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: Text(
              body,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                height: 1.55,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── How It Works ─────────────────────────────────────────────────────────────

class _HowItWorksSection extends StatelessWidget {
  static const _steps = [
    (
      num: '01',
      title: 'Choose Your Service',
      body:
          'Browse our packages and pick the shoot type that fits your occasion and budget.',
    ),
    (
      num: '02',
      title: 'Book & Confirm',
      body:
          'Contact us on WhatsApp or through the portal to lock in your date and get a quote.',
    ),
    (
      num: '03',
      title: 'Shoot Day',
      body:
          'Our team arrives prepared — creative direction, lighting, and equipment all handled.',
    ),
    (
      num: '04',
      title: 'Receive Your Gallery',
      body:
          'Professionally edited photos delivered to your private client portal in days.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.xxl,
        AppSpacing.md,
        AppSpacing.xxl,
      ),
      child: Column(
        children: [
          Text(
            'HOW IT WORKS',
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.primary,
              letterSpacing: 3.0,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Simple Process,\nExceptional Results.',
            style: GoogleFonts.oswald(
              fontSize: 28,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
              height: 1.05,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xl),
          ..._steps.asMap().entries.map((entry) {
            final isLast = entry.key == _steps.length - 1;
            final s = entry.value;
            return _StepRow(
              num: s.num,
              title: s.title,
              body: s.body,
              isLast: isLast,
            );
          }),
        ],
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  final String num;
  final String title;
  final String body;
  final bool isLast;

  const _StepRow({
    required this.num,
    required this.title,
    required this.body,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Number + connector line
          Column(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.45),
                    width: 1.5,
                  ),
                ),
                child: Center(
                  child: Text(
                    num,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 1.5,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.50),
                          Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.10),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: AppSpacing.md),
          // Text
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    body,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Testimonials ─────────────────────────────────────────────────────────────

class _TestimonialsSection extends StatelessWidget {
  static const _reviews = [
    (
      name: 'Sara & Yonas',
      event: 'Wedding, Sep 2025',
      quote:
          '"AD Pictures captured our wedding day beyond our wildest expectations. Every emotion, every detail — perfectly preserved. The team was incredibly professional."',
    ),
    (
      name: 'Kidist M.',
      event: 'Graduation, Jul 2025',
      quote:
          '"I was nervous about photos but the team made me feel completely at ease. The final gallery was stunning — my family was speechless. Absolutely worth every birr."',
    ),
    (
      name: 'Habesha Events Co.',
      event: 'Corporate Event, Aug 2025',
      quote:
          '"We\'ve worked with many photographers for our events. AD Pictures is on a completely different level. Fast delivery, stunning quality, and true professionals."',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerLowest,
      padding: const EdgeInsets.fromLTRB(0, AppSpacing.xxl, 0, AppSpacing.xxl),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Column(
              children: [
                Text(
                  'CLIENT STORIES',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.primary,
                    letterSpacing: 3.0,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Words From\nOur Clients.',
                  style: GoogleFonts.inter(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: Theme.of(context).colorScheme.onSurface,
                    letterSpacing: -0.5,
                    height: 1.2,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          SizedBox(
            height: 210,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              itemCount: _reviews.length,
              separatorBuilder: (context, _) =>
                  const SizedBox(width: AppSpacing.sm),
              itemBuilder: (context, index) {
                final r = _reviews[index];
                return _ReviewCard(
                  name: r.name,
                  event: r.event,
                  quote: r.quote,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final String name;
  final String event;
  final String quote;

  const _ReviewCard({
    required this.name,
    required this.event,
    required this.quote,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width * 0.78;
    return Container(
      width: width,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Theme.of(
              context,
            ).colorScheme.primary.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stars
          Row(
            children: List.generate(
              5,
              (_) => Icon(
                Icons.star,
                color: Theme.of(context).colorScheme.primary,
                size: 14,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Expanded(
            child: Text(
              quote,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontStyle: FontStyle.italic,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                height: 1.6,
              ),
              maxLines: 5,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: 0.15),
                  border: Border.all(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.35),
                  ),
                ),
                child: Icon(
                  Icons.person,
                  color: Theme.of(context).colorScheme.primary,
                  size: 18,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    event,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Booking CTA ─────────────────────────────────────────────────────────────

class _BookingCTASection extends StatelessWidget {
  final VoidCallback onBook;
  final bool isLoggedIn;
  const _BookingCTASection({required this.onBook, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(AppSpacing.md),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        boxShadow: [
          BoxShadow(
            color: Theme.of(
              context,
            ).colorScheme.primary.withValues(alpha: 0.20),
            blurRadius: 40,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background image
          SizedBox(
            height: 300,
            child: AdCachedImage(
              url:
                  'https://images.unsplash.com/photo-1606216794074-735e91aa2c92?w=800',
              fit: BoxFit.cover,
            ),
          ),
          // Overlay
          Container(
            height: 300,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Theme.of(
                    context,
                  ).scaffoldBackgroundColor.withValues(alpha: 0.55),
                  Theme.of(
                    context,
                  ).scaffoldBackgroundColor.withValues(alpha: 0.88),
                ],
              ),
            ),
          ),
          // Gold radial glow
          Container(
            height: 300,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 0.8,
                colors: [
                  Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          // Content
          SizedBox(
            height: 300,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'READY TO BOOK?',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.primary,
                        letterSpacing: 3.5,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Let\'s Create Something\nUnforgettable Together.',
                      style: GoogleFonts.oswald(
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.onSurface,
                        height: 1.05,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Reach out on WhatsApp and we\'ll get\nback to you within 24 hours.',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _HeroCTA(
                          label: 'WHATSAPP US',
                          filled: true,
                          onTap: onBook,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        _HeroCTA(
                          label: isLoggedIn ? 'MY PORTAL' : 'SIGN IN',
                          filled: false,
                          onTap: () => isLoggedIn
                              ? context.go(RouteNames.home)
                              : context.push(RouteNames.login),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Footer ──────────────────────────────────────────────────────────────────

class _FooterSection extends StatelessWidget {
  final VoidCallback onInquire;
  const _FooterSection({required this.onInquire});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.xl,
        AppSpacing.md,
        AppSpacing.xl,
      ),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Theme.of(
              context,
            ).colorScheme.primary.withValues(alpha: 0.10),
          ),
        ),
        color: Theme.of(context).scaffoldBackgroundColor,
      ),
      child: Column(
        children: [
          // Logo
          SizedBox(
            height: 48,
            child: Image.asset(
              'assets/images/ad_pictures_logo.jpg',
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'THINK  ·  IMAGINE  ·  CREATE',
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.primary,
              letterSpacing: 3.0,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Professional photography studio based in\nAddis Ababa, Ethiopia.',
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.lg),

          // WhatsApp contact
          GestureDetector(
            onTap: onInquire,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                border: Border.all(
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: 0.35),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.chat_bubble_outline,
                    color: Theme.of(context).colorScheme.primary,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '+251 927 171 730',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.primary,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Divider(color: Theme.of(context).colorScheme.outlineVariant),
          const SizedBox(height: AppSpacing.md),
          Text(
            '© 2025 AD PICTURES — ALL RIGHTS RESERVED',
            style: GoogleFonts.inter(
              fontSize: 9,
              fontWeight: FontWeight.w500,
              color: Theme.of(context).colorScheme.outline,
              letterSpacing: 2.0,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
