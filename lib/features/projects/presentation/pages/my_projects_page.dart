import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/widgets/ad_cached_image.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/status_badge.dart';

class MyProjectsPage extends StatefulWidget {
  const MyProjectsPage({super.key});

  @override
  State<MyProjectsPage> createState() => _MyProjectsPageState();
}

class _MyProjectsPageState extends State<MyProjectsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Projects'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => context.push(RouteNames.notifications),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [Tab(text: 'Active'), Tab(text: 'Past')],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _ActiveProjectsTab(),
          const Center(child: Text('No past projects')),
        ],
      ),
    );
  }
}

class _ActiveProjectsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        SectionHeader(title: 'Current Shoots'),
        const SizedBox(height: AppSpacing.sm),
        _ProjectCard(
          title: 'Luxury Real Estate Shoot',
          date: 'Shoot Date: Oct 24, 2025',
          phase: 'Editing in Progress',
          progress: 0.65,
          imageUrl: 'https://images.unsplash.com/photo-1582268611958-ebfd161ef9cf?w=400',
          projectId: '1',
        ),
        const SizedBox(height: AppSpacing.md),
        _ProjectCard(
          title: 'Wedding Highlights',
          date: 'Shoot Date: Oct 10, 2025',
          phase: 'Ready for Proofing',
          progress: 0.9,
          imageUrl: 'https://images.unsplash.com/photo-1606216794074-735e91aa2c92?w=400',
          projectId: '2',
        ),
        const SizedBox(height: AppSpacing.lg),
        SectionHeader(title: 'Recent Deliveries', actionLabel: 'See all'),
        const SizedBox(height: AppSpacing.sm),
        _DeliveriesCarousel(),
        const SizedBox(height: AppSpacing.bottomNavPadding),
      ],
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final String title;
  final String date;
  final String phase;
  final double progress;
  final String imageUrl;
  final String projectId;

  const _ProjectCard({
    required this.title,
    required this.date,
    required this.phase,
    required this.progress,
    required this.imageUrl,
    required this.projectId,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('${RouteNames.projects}/$projectId'),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: AppColors.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 7,
                  child: AdCachedImage(url: imageUrl),
                ),
                Positioned(
                  top: AppSpacing.sm,
                  left: AppSpacing.sm,
                  child: StatusBadge(type: BadgeType.inProgress),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text(date,
                      style: GoogleFonts.inter(
                          fontSize: 12, color: AppColors.onSurfaceVariant)),
                  const SizedBox(height: AppSpacing.sm),

                  // Phase label
                  Text(
                    phase.toUpperCase(),
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.2,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 6),

                  // Progress bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 6,
                      backgroundColor: AppColors.outlineVariant,
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(AppColors.primary),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () =>
                          context.push('${RouteNames.projects}/$projectId'),
                      child: const Text('View Live Status →'),
                    ),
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

class _DeliveriesCarousel extends StatelessWidget {
  static const _deliveries = [
    ('Brand Campaign A', 'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=300'),
    ('Portrait Series', 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300'),
    ('Event Coverage', 'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?w=300'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _deliveries.length,
        separatorBuilder: (context, index) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          final item = _deliveries[index];
          return SizedBox(
            width: 140,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              child: Stack(
                children: [
                  AdCachedImage(url: item.$2),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      color: Colors.black54,
                      child: Text(
                        item.$1,
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
