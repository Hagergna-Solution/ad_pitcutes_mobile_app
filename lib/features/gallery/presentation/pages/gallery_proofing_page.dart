import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/widgets/ad_cached_image.dart';
import '../../../../core/widgets/primary_button.dart';

enum PhotoState { normal, selected, approved, revision, favorited }

class GalleryProofingPage extends StatefulWidget {
  const GalleryProofingPage({super.key});

  @override
  State<GalleryProofingPage> createState() => _GalleryProofingPageState();
}

class _GalleryProofingPageState extends State<GalleryProofingPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Map<String, PhotoState> _photoStates = {};

  static const _photos = [
    (id: 'p1', url: 'https://images.unsplash.com/photo-1606216794074-735e91aa2c92?w=400'),
    (id: 'p2', url: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400'),
    (id: 'p3', url: 'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=400'),
    (id: 'p4', url: 'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?w=400'),
    (id: 'p5', url: 'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=400'),
    (id: 'p6', url: 'https://images.unsplash.com/photo-1452457750107-be624b2d4c05?w=400'),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _photoStates['p1'] = PhotoState.selected;
    _photoStates['p4'] = PhotoState.approved;
    _photoStates['p6'] = PhotoState.revision;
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
        title: Column(
          children: [
            const Text('Client Portal'),
            Text(
              'REVIEW & PROOFING',
              style: GoogleFonts.inter(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.5,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'All Media (6)'),
            Tab(text: 'Favorites'),
            Tab(text: 'Revisions (1)'),
          ],
        ),
      ),
      body: Stack(
        children: [
          TabBarView(
            controller: _tabController,
            children: [
              _PhotoGrid(
                photos: _photos,
                photoStates: _photoStates,
                onPhotoTap: _toggleSelect,
                onPhotoLongPress: (id) => context.push(
                  '${RouteNames.gallery}/proj1/annotate/$id',
                ),
              ),
              _PhotoGrid(
                photos: _photos
                    .where((p) => _photoStates[p.id] == PhotoState.favorited)
                    .toList(),
                photoStates: _photoStates,
                onPhotoTap: _toggleSelect,
                onPhotoLongPress: (id) {},
              ),
              _PhotoGrid(
                photos: _photos
                    .where((p) => _photoStates[p.id] == PhotoState.revision)
                    .toList(),
                photoStates: _photoStates,
                onPhotoTap: _toggleSelect,
                onPhotoLongPress: (id) {},
              ),
            ],
          ),

          // Floating action bar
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
              color: Theme.of(context).colorScheme.surface,
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.favorite_border,
                        color: AppColors.primary),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: PrimaryButton(
                      label: 'Approve Gallery',
                      onPressed: () {},
                      height: 44,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.edit_note, color: AppColors.error),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _toggleSelect(String id) {
    setState(() {
      final current = _photoStates[id] ?? PhotoState.normal;
      _photoStates[id] =
          current == PhotoState.selected ? PhotoState.normal : PhotoState.selected;
    });
  }
}

class _PhotoGrid extends StatelessWidget {
  final List<({String id, String url})> photos;
  final Map<String, PhotoState> photoStates;
  final ValueChanged<String> onPhotoTap;
  final ValueChanged<String> onPhotoLongPress;

  const _PhotoGrid({
    required this.photos,
    required this.photoStates,
    required this.onPhotoTap,
    required this.onPhotoLongPress,
  });

  @override
  Widget build(BuildContext context) {
    if (photos.isEmpty) {
      return const Center(child: Text('No photos'));
    }
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.md, AppSpacing.sm, AppSpacing.md, 80),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppSpacing.sm,
        mainAxisSpacing: AppSpacing.sm,
        childAspectRatio: 4 / 5,
      ),
      itemCount: photos.length,
      itemBuilder: (context, index) {
        final photo = photos[index];
        final state = photoStates[photo.id] ?? PhotoState.normal;
        return GestureDetector(
          onTap: () => onPhotoTap(photo.id),
          onLongPress: () => onPhotoLongPress(photo.id),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            child: Stack(
              fit: StackFit.expand,
              children: [
                AdCachedImage(url: photo.url),

                // State overlay
                if (state == PhotoState.selected)
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.primary, width: 2),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                  ),
                if (state == PhotoState.revision)
                  Container(color: Colors.red.withValues(alpha: 0.2)),

                // Badge
                if (state == PhotoState.selected)
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.check,
                          color: AppColors.onPrimary, size: 14),
                    ),
                  ),
                if (state == PhotoState.approved)
                  Positioned(
                    top: 6,
                    left: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.statusGreen,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'Approved',
                        style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.white),
                      ),
                    ),
                  ),
                if (state == PhotoState.revision)
                  Positioned(
                    top: 6,
                    left: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.statusRed,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'Revision',
                        style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
