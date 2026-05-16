import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/ad_cached_image.dart';
import '../../../../core/widgets/primary_button.dart';

// ── Service data ──────────────────────────────────────────────────────────────

class _ServiceInfo {
  final String title;
  final String category;
  final String priceFrom;
  final String description;
  final String heroUrl;
  final List<String> photos;

  const _ServiceInfo({
    required this.title,
    required this.category,
    required this.priceFrom,
    required this.description,
    required this.heroUrl,
    required this.photos,
  });
}

const _whatsappNumber = '251927171730';

const _catalog = <String, _ServiceInfo>{
  'weddings': _ServiceInfo(
    title: 'Wedding Photography',
    category: 'CEREMONY',
    priceFrom: 'ETB 12,500',
    description:
        'Your wedding day is one of the most meaningful moments of your life. '
        'Our full-day wedding coverage includes two photographers, a pre-shoot consultation, '
        'professionally edited gallery, and a premium album — so every emotion and detail is preserved forever.',
    heroUrl:
        'https://images.unsplash.com/photo-1606216794074-735e91aa2c92?w=1200',
    photos: [
      'https://images.unsplash.com/photo-1519741497674-611481863552?w=600',
      'https://images.unsplash.com/photo-1511285560929-80b456fea0bc?w=600',
      'https://images.unsplash.com/photo-1515934751635-c81c6bc9a2d8?w=600',
      'https://images.unsplash.com/photo-1583939003579-730e3918a45a?w=600',
      'https://images.unsplash.com/photo-1520854221256-17451cc331bf?w=600',
      'https://images.unsplash.com/photo-1606216794074-735e91aa2c92?w=600',
      'https://images.unsplash.com/photo-1478146059778-26028b07395a?w=600',
      'https://images.unsplash.com/photo-1537633552985-df8429e8048b?w=600',
    ],
  ),
  'graduation': _ServiceInfo(
    title: 'Graduation Sessions',
    category: 'MILESTONE',
    priceFrom: 'ETB 4,500',
    description:
        'Commemorate your achievement with a session that captures the pride and joy of graduation. '
        'We offer both studio and outdoor options across Addis Ababa, '
        'with professional styling guidance and same-day preview delivery.',
    heroUrl:
        'https://images.unsplash.com/photo-1523580494863-6f3031224c94?w=1200',
    photos: [
      'https://images.unsplash.com/photo-1523580494863-6f3031224c94?w=600',
      'https://images.unsplash.com/photo-1627556704302-624286467c65?w=600',
      'https://images.unsplash.com/photo-1541339907198-e08756dedf3f?w=600',
      'https://images.unsplash.com/photo-1592280771190-3e2e4d571952?w=600',
      'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?w=600',
      'https://images.unsplash.com/photo-1564981797816-1043664bf78d?w=600',
    ],
  ),
  'concerts': _ServiceInfo(
    title: 'Concerts & Events',
    category: 'LIVE EVENTS',
    priceFrom: 'ETB 6,000',
    description:
        'Fast-moving, high-energy events demand a photographer who understands the moment. '
        'Our event team is equipped with fast-aperture lenses and fast reflexes — '
        'capturing artists, crowds, and atmosphere in stunning clarity, even in low light.',
    heroUrl:
        'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=1200',
    photos: [
      'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=600',
      'https://images.unsplash.com/photo-1459749411175-04bf5292ceea?w=600',
      'https://images.unsplash.com/photo-1501281668745-f7f57925c3b4?w=600',
      'https://images.unsplash.com/photo-1429962714451-bb934ecdc4ec?w=600',
      'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?w=600',
      'https://images.unsplash.com/photo-1470229722913-7c0e2dbbafd3?w=600',
    ],
  ),
  'corporate': _ServiceInfo(
    title: 'Corporate & Brand',
    category: 'BUSINESS',
    priceFrom: 'ETB 8,500',
    description:
        'From product launches to conference keynotes and brand identity shoots, '
        'we bring a professional yet creative eye to every business assignment. '
        'Our deliverables are crisp, on-brand, and ready for both print and digital use.',
    heroUrl: 'https://images.unsplash.com/photo-1542744094-3a31f272c490?w=1200',
    photos: [
      'https://images.unsplash.com/photo-1542744094-3a31f272c490?w=600',
      'https://images.unsplash.com/photo-1573164713714-d95e436ab8d6?w=600',
      'https://images.unsplash.com/photo-1551818255-e6e10975bc17?w=600',
      'https://images.unsplash.com/photo-1560523160-754a9e25c68f?w=600',
      'https://images.unsplash.com/photo-1552664730-d307ca884978?w=600',
      'https://images.unsplash.com/photo-1515187029135-18ee286d815b?w=600',
    ],
  ),
  'portrait': _ServiceInfo(
    title: 'Portrait Sessions',
    category: 'PORTRAITS',
    priceFrom: 'ETB 3,800',
    description:
        'Whether in our studio or at a curated outdoor location around Addis Ababa, '
        'our portrait sessions are designed to make you feel comfortable and confident. '
        'The result: images that feel authentic and look extraordinary.',
    heroUrl:
        'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=1200',
    photos: [
      'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=600',
      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=600',
      'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=600',
      'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=600',
      'https://images.unsplash.com/photo-1524250502761-1ac6f2e30d43?w=600',
      'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=600',
    ],
  ),
  'fashion': _ServiceInfo(
    title: 'Fashion & Editorial',
    category: 'EDITORIAL',
    priceFrom: 'ETB 9,800',
    description:
        'High-concept editorial photography for magazines, lookbooks, and brand campaigns. '
        'We work closely with stylists, MUAs, and creative directors to produce '
        'visuals with narrative depth — striking imagery that sells a feeling, not just a product.',
    heroUrl:
        'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=1200',
    photos: [
      'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=600',
      'https://images.unsplash.com/photo-1452457750107-be624b2d4c05?w=600',
      'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?w=600',
      'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=600',
      'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600',
      'https://images.unsplash.com/photo-1581044777550-4cfa60707c03?w=600',
    ],
  ),
};

// ── Page ──────────────────────────────────────────────────────────────────────

class ServicePortfolioPage extends StatelessWidget {
  final String serviceId;
  const ServicePortfolioPage({super.key, required this.serviceId});

  Future<void> _openWhatsApp() async {
    final uri = Uri.parse('https://wa.me/$_whatsappNumber');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final info = _catalog[serviceId];
    if (info == null) {
      return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: const Center(child: Text('Service not found')),
      );
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // ── Hero app bar ───────────────────────────────────────────────
              SliverAppBar(
                expandedHeight: 320,
                pinned: true,
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                surfaceTintColor: Colors.transparent,
                leading: Padding(
                  padding: const EdgeInsets.all(8),
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.45),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      AdCachedImage(url: info.heroUrl, fit: BoxFit.cover),
                      // Gradient
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            stops: const [0.3, 1.0],
                            colors: [
                              Colors.transparent,
                              Theme.of(context).scaffoldBackgroundColor,
                            ],
                          ),
                        ),
                      ),
                      // Gold radial
                      Container(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: Alignment.bottomCenter,
                            radius: 0.9,
                            colors: [
                              Theme.of(
                                context,
                              ).colorScheme.primary.withValues(alpha: 0.08),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                      // Service info pinned to bottom of hero
                      Positioned(
                        bottom: AppSpacing.md,
                        left: AppSpacing.md,
                        right: AppSpacing.md,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Theme.of(
                                  context,
                                ).colorScheme.primary.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusFull,
                                ),
                                border: Border.all(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primary.withValues(alpha: 0.40),
                                ),
                              ),
                              child: Text(
                                info.category,
                                style: GoogleFonts.inter(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: Theme.of(context).colorScheme.primary,
                                  letterSpacing: 2.5,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              info.title,
                              style: GoogleFonts.inter(
                                fontSize: 28,
                                fontWeight: FontWeight.w900,
                                color: Theme.of(context).colorScheme.onSurface,
                                letterSpacing: -0.5,
                                height: 1.1,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ── Description + price ───────────────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.lg,
                    AppSpacing.md,
                    0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Price badge
                      Row(
                        children: [
                          Icon(
                            Icons.local_offer_outlined,
                            color: Theme.of(context).colorScheme.primary,
                            size: 16,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Starting from ',
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurfaceVariant,
                            ),
                          ),
                          ShaderMask(
                            shaderCallback: (bounds) => LinearGradient(
                              colors: [
                                Theme.of(context).colorScheme.primary,
                                Color(0xFFE8D06A),
                              ],
                            ).createShader(bounds),
                            child: Text(
                              info.priceFrom,
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        info.description,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                          height: 1.7,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // Gallery header
                      Row(
                        children: [
                          Text(
                            'PORTFOLIO',
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Theme.of(context).colorScheme.primary,
                              letterSpacing: 3.0,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Container(
                              height: 1,
                              color: Theme.of(
                                context,
                              ).colorScheme.primary.withValues(alpha: 0.20),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            '${info.photos.length} SHOTS',
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurfaceVariant,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                    ],
                  ),
                ),
              ),

              // ── Photo masonry grid ─────────────────────────────────────────
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  0,
                  AppSpacing.md,
                  120, // leaves room for the sticky button
                ),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: AppSpacing.xs,
                    mainAxisSpacing: AppSpacing.xs,
                    childAspectRatio: 3 / 4,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) =>
                        _PortfolioThumb(url: info.photos[index], index: index),
                    childCount: info.photos.length,
                  ),
                ),
              ),
            ],
          ),

          // ── Sticky booking bar ─────────────────────────────────────────────
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.md,
                MediaQuery.of(context).padding.bottom + AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                border: Border(
                  top: BorderSide(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.15),
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.45),
                    blurRadius: 20,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: PrimaryButton(
                      label: 'Book This Service',
                      icon: Icons.chat_bubble_outline,
                      onPressed: _openWhatsApp,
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

// ── Thumb tile ────────────────────────────────────────────────────────────────

class _PortfolioThumb extends StatelessWidget {
  final String url;
  final int index;
  const _PortfolioThumb({required this.url, required this.index});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AdCachedImage(url: url, fit: BoxFit.cover),
          // Subtle number badge
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.50),
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              ),
              child: Text(
                (index + 1).toString().padLeft(2, '0'),
                style: GoogleFonts.inter(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).colorScheme.primary,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
