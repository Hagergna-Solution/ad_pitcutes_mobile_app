import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/ad_cached_image.dart';
import '../../../../core/routes/main_shell.dart';

// ── Service data (mirrors service_portfolio_page.dart catalog) ────────────────

class _ServiceEntry {
  final String id;
  final String title;
  final String category;
  final String priceFrom;
  final String heroUrl;

  const _ServiceEntry({
    required this.id,
    required this.title,
    required this.category,
    required this.priceFrom,
    required this.heroUrl,
  });
}

const _services = <_ServiceEntry>[
  _ServiceEntry(
    id: 'weddings',
    title: 'Wedding Photography',
    category: 'CEREMONY',
    priceFrom: 'ETB 12,500',
    heroUrl:
        'https://images.unsplash.com/photo-1606216794074-735e91aa2c92?w=800',
  ),
  _ServiceEntry(
    id: 'graduation',
    title: 'Graduation Sessions',
    category: 'MILESTONE',
    priceFrom: 'ETB 4,500',
    heroUrl:
        'https://images.unsplash.com/photo-1523580494863-6f3031224c94?w=800',
  ),
  _ServiceEntry(
    id: 'concerts',
    title: 'Concerts & Events',
    category: 'LIVE EVENTS',
    priceFrom: 'ETB 6,000',
    heroUrl:
        'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=800',
  ),
  _ServiceEntry(
    id: 'corporate',
    title: 'Corporate & Brand',
    category: 'BUSINESS',
    priceFrom: 'ETB 8,500',
    heroUrl: 'https://images.unsplash.com/photo-1542744094-3a31f272c490?w=800',
  ),
  _ServiceEntry(
    id: 'portrait',
    title: 'Portrait Sessions',
    category: 'PORTRAITS',
    priceFrom: 'ETB 3,800',
    heroUrl:
        'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=800',
  ),
  _ServiceEntry(
    id: 'fashion',
    title: 'Fashion & Editorial',
    category: 'EDITORIAL',
    priceFrom: 'ETB 9,800',
    heroUrl:
        'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=800',
  ),
];

const _filterTabs = [
  'All',
  'CEREMONY',
  'MILESTONE',
  'LIVE EVENTS',
  'BUSINESS',
  'PORTRAITS',
  'EDITORIAL',
];

// ── Page ──────────────────────────────────────────────────────────────────────

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  String _activeFilter = 'All';

  List<_ServiceEntry> get _filtered => _activeFilter == 'All'
      ? _services
      : _services.where((s) => s.category == _activeFilter).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            // ── Header ────────────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 0),
                child: Row(
                  children: [
                    Text(
                      'PORTFOLIO',
                      style: GoogleFonts.oswald(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.onSurface,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusFull,
                        ),
                        border: Border.all(
                          color: Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.16),
                        ),
                      ),
                      child: Text(
                        '${_services.length} SERVICES',
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Theme.of(context).colorScheme.primary,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Category filter tabs ──────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: AppSpacing.md),
                child: SizedBox(
                  height: 36,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    itemCount: _filterTabs.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: AppSpacing.xs),
                    itemBuilder: (context, i) {
                      final tab = _filterTabs[i];
                      final active = _activeFilter == tab;
                      return GestureDetector(
                        onTap: () => setState(() => _activeFilter = tab),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: active
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(
                                    context,
                                  ).colorScheme.surfaceContainer,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                            border: Border.all(
                              color: active
                                  ? Theme.of(context).colorScheme.primary
                                  : (Theme.of(context).dividerTheme.color ??
                                        Theme.of(
                                          context,
                                        ).colorScheme.outlineVariant),
                            ),
                          ),
                          child: Text(
                            tab,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: active
                                  ? Colors.white
                                  : Theme.of(
                                      context,
                                    ).colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            // ── Grid ─────────────────────────────────────────────────────────
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.md,
                AppSpacing.md,
                0,
              ),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppSpacing.xs,
                  mainAxisSpacing: AppSpacing.xs,
                  childAspectRatio: 3 / 4,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _ServiceCard(
                    entry: _filtered[index],
                    onTap: () =>
                        context.push('/explore/${_filtered[index].id}'),
                  ),
                  childCount: _filtered.length,
                ),
              ),
            ),

            SliverToBoxAdapter(child: BottomNavSpacer()),
          ],
        ),
      ),
    );
  }
}

// ── Service card tile ──────────────────────────────────────────────────────────

class _ServiceCard extends StatelessWidget {
  final _ServiceEntry entry;
  final VoidCallback onTap;

  const _ServiceCard({required this.entry, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AdCachedImage(url: entry.heroUrl, fit: BoxFit.cover),
            // Gradient overlay
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.4, 1.0],
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.85),
                  ],
                ),
              ),
            ),
            // Category badge
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  border: Border.all(
                    color: Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.16),
                  ),
                ),
                child: Text(
                  entry.category,
                  style: GoogleFonts.inter(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.primary,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
            ),
            // Title + price at bottom
            Positioned(
              bottom: 10,
              left: 10,
              right: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    entry.title,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.local_offer_outlined,
                        color: Theme.of(context).colorScheme.primary,
                        size: 11,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'From ${entry.priceFrom}',
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
