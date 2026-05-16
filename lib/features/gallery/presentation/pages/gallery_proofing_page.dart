import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/widgets/ad_cached_image.dart';
import '../../../../core/widgets/primary_button.dart';

enum PhotoState { normal, selected, approved, revision, favorited }

// Gallery data per order
class _OrderGallery {
  final String orderId;
  final String orderName;
  final List<({String id, String url})> photos;

  const _OrderGallery({
    required this.orderId,
    required this.orderName,
    required this.photos,
  });
}

const _kOrderGalleries = [
  _OrderGallery(
    orderId: 'ORD-2024-0051',
    orderName: 'Wedding · Sara & Yonas',
    photos: [
      (
        id: 'p1',
        url:
            'https://images.unsplash.com/photo-1606216794074-735e91aa2c92?w=400',
      ),
      (
        id: 'p2',
        url:
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400',
      ),
      (
        id: 'p3',
        url:
            'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=400',
      ),
      (
        id: 'p4',
        url:
            'https://images.unsplash.com/photo-1519741497674-611481863552?w=400',
      ),
    ],
  ),
  _OrderGallery(
    orderId: 'ORD-2025-0188',
    orderName: 'Fashion Editorial',
    photos: [
      (
        id: 'e1',
        url:
            'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=400',
      ),
      (
        id: 'e2',
        url:
            'https://images.unsplash.com/photo-1452457750107-be624b2d4c05?w=400',
      ),
    ],
  ),
];

// All photos combined for the "All" view
List<({String id, String url})> get _kAllPhotos =>
    _kOrderGalleries.expand((g) => g.photos).toList();

class GalleryProofingPage extends StatefulWidget {
  /// When [orderId] is provided the page is opened as a standalone deep-link
  /// (with a back button). When null it is the regular bottom-nav Gallery tab.
  final String? orderId;

  const GalleryProofingPage({super.key, this.orderId});

  @override
  State<GalleryProofingPage> createState() => _GalleryProofingPageState();
}

class _GalleryProofingPageState extends State<GalleryProofingPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Map<String, PhotoState> _photoStates = {};
  final Map<String, String> _photoComments = {};
  String? _lastSelectedId;

  // null = show all orders; non-null = filter by that order
  String? _selectedOrderId;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    // If opened from an order detail, pin to that order
    if (widget.orderId != null) {
      _selectedOrderId = widget.orderId;
    }

    _photoStates['p1'] = PhotoState.selected;
    _photoStates['p4'] = PhotoState.approved;
    _photoStates['e2'] = PhotoState.revision;
    _lastSelectedId = 'p1';
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<({String id, String url})> get _visiblePhotos {
    if (_selectedOrderId == null) return _kAllPhotos;
    final gallery = _kOrderGalleries.firstWhere(
      (g) => g.orderId == _selectedOrderId,
      orElse: () => _kOrderGalleries.first,
    );
    return gallery.photos;
  }

  void _toggleSelect(String id) {
    setState(() {
      final current = _photoStates[id] ?? PhotoState.normal;
      if (current == PhotoState.selected) {
        _photoStates[id] = PhotoState.normal;
        if (_lastSelectedId == id) _lastSelectedId = null;
      } else {
        _photoStates[id] = PhotoState.selected;
        _lastSelectedId = id;
      }
    });
  }

  void _openCommentSheet(String photoId) {
    final allPhotos = _kAllPhotos;
    final photo = allPhotos.firstWhere((p) => p.id == photoId);
    final controller = TextEditingController(
      text: _photoComments[photoId] ?? '',
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
          ),
          child: _CommentSheet(
            photoUrl: photo.url,
            controller: controller,
            existingComment: _photoComments[photoId],
            onSubmit: (text) {
              setState(() {
                if (text.trim().isEmpty) {
                  _photoComments.remove(photoId);
                } else {
                  _photoComments[photoId] = text.trim();
                }
              });
              Navigator.of(ctx).pop();
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasSelection =
        _lastSelectedId != null &&
        _photoStates[_lastSelectedId] == PhotoState.selected;

    final isDeepLink = widget.orderId != null;
    final photos = _visiblePhotos;
    final revisionPhotos = photos
        .where((p) => _photoStates[p.id] == PhotoState.revision)
        .toList();
    final favoritePhotos = photos
        .where((p) => _photoStates[p.id] == PhotoState.favorited)
        .toList();

    return Scaffold(
      appBar: AppBar(
        leading: isDeepLink
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.of(context).pop(),
              )
            : null,
        title: Column(
          children: [
            Text(
              isDeepLink
                  ? 'Order ${widget.orderId!.toUpperCase()}'
                  : 'Client Portal',
            ),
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
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(
            isDeepLink ? kTextTabBarHeight : kTextTabBarHeight + 52,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Order selector — only shown in bottom-nav (non-deep-link) mode
              if (!isDeepLink)
                SizedBox(
                  height: 52,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    children: [
                      _OrderChip(
                        label: 'All Galleries',
                        isSelected: _selectedOrderId == null,
                        onTap: () => setState(() => _selectedOrderId = null),
                      ),
                      const SizedBox(width: 6),
                      ..._kOrderGalleries.map(
                        (g) => Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: _OrderChip(
                            label: g.orderId,
                            isSelected: _selectedOrderId == g.orderId,
                            onTap: () =>
                                setState(() => _selectedOrderId = g.orderId),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              TabBar(
                controller: _tabController,
                tabs: [
                  Tab(text: 'All Media (${photos.length})'),
                  Tab(text: 'Favorites'),
                  Tab(text: 'Revisions (${revisionPhotos.length})'),
                ],
              ),
            ],
          ),
        ),
      ),
      body: Stack(
        children: [
          TabBarView(
            controller: _tabController,
            children: [
              _PhotoGrid(
                photos: photos,
                photoStates: _photoStates,
                photoComments: _photoComments,
                onPhotoTap: _toggleSelect,
                onPhotoLongPress: (id) =>
                    context.push('${RouteNames.gallery}/proj1/annotate/$id'),
              ),
              _PhotoGrid(
                photos: favoritePhotos,
                photoStates: _photoStates,
                photoComments: _photoComments,
                onPhotoTap: _toggleSelect,
                onPhotoLongPress: (id) {},
              ),
              _PhotoGrid(
                photos: revisionPhotos,
                photoStates: _photoStates,
                photoComments: _photoComments,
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
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                border: Border(
                  top: BorderSide(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.30),
                    blurRadius: 16,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.favorite_border,
                      color: AppColors.primary,
                    ),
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
                  Tooltip(
                    message: hasSelection
                        ? 'Add comment to selected photo'
                        : 'Select a photo first',
                    child: GestureDetector(
                      onTap: hasSelection
                          ? () => _openCommentSheet(_lastSelectedId!)
                          : null,
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: hasSelection
                              ? Theme.of(
                                  context,
                                ).colorScheme.primary.withValues(alpha: 0.12)
                              : Colors.transparent,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: hasSelection
                                ? Theme.of(
                                    context,
                                  ).colorScheme.primary.withValues(alpha: 0.40)
                                : Theme.of(context).colorScheme.outlineVariant,
                          ),
                        ),
                        child: Icon(
                          Icons.edit_note_rounded,
                          color: hasSelection
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.onSurfaceVariant
                                    .withValues(alpha: 0.40),
                          size: 22,
                        ),
                      ),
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

// ─── Order chip ───────────────────────────────────────────────────────────────

class _OrderChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _OrderChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.primary.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          border: Border.all(
            color: isSelected
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.primary.withValues(alpha: 0.16),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: isSelected
                ? Colors.white
                : Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    );
  }
}

// ─── Comment bottom sheet ─────────────────────────────────────────────────────

class _CommentSheet extends StatelessWidget {
  final String photoUrl;
  final TextEditingController controller;
  final String? existingComment;
  final ValueChanged<String> onSubmit;

  const _CommentSheet({
    required this.photoUrl,
    required this.controller,
    required this.existingComment,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainer,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                child: SizedBox(
                  width: 56,
                  height: 56,
                  child: AdCachedImage(url: photoUrl),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      existingComment != null ? 'EDIT COMMENT' : 'ADD COMMENT',
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Theme.of(context).colorScheme.primary,
                        letterSpacing: 2.0,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Leave a note for the editor about this photo',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
            ),
            child: TextField(
              controller: controller,
              autofocus: true,
              maxLines: 4,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              decoration: InputDecoration(
                hintText:
                    'e.g. "Please brighten the background slightly and remove the shadow on the left…"',
                hintStyle: GoogleFonts.inter(
                  fontSize: 13,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurfaceVariant.withValues(alpha: 0.50),
                  height: 1.5,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.all(AppSpacing.md),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              if (existingComment != null)
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => onSubmit(''),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Theme.of(
                        context,
                      ).colorScheme.onSurfaceVariant,
                      side: BorderSide(
                        color: Theme.of(context).colorScheme.outlineVariant,
                      ),
                      minimumSize: const Size(0, 48),
                      shape: const StadiumBorder(),
                    ),
                    child: Text(
                      'Remove',
                      style: GoogleFonts.inter(fontSize: 13),
                    ),
                  ),
                ),
              if (existingComment != null) const SizedBox(width: AppSpacing.sm),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: () => onSubmit(controller.text),
                  style:
                      ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Theme.of(
                          context,
                        ).colorScheme.onPrimary,
                        minimumSize: const Size(0, 48),
                        shape: const StadiumBorder(),
                        elevation: 0,
                      ).copyWith(
                        overlayColor: WidgetStateProperty.all(
                          Colors.black.withValues(alpha: 0.10),
                        ),
                      ),
                  child: Text(
                    'Save Comment',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── Photo grid ───────────────────────────────────────────────────────────────

class _PhotoGrid extends StatelessWidget {
  final List<({String id, String url})> photos;
  final Map<String, PhotoState> photoStates;
  final Map<String, String> photoComments;
  final ValueChanged<String> onPhotoTap;
  final ValueChanged<String> onPhotoLongPress;

  const _PhotoGrid({
    required this.photos,
    required this.photoStates,
    required this.photoComments,
    required this.onPhotoTap,
    required this.onPhotoLongPress,
  });

  @override
  Widget build(BuildContext context) {
    if (photos.isEmpty) {
      return Center(
        child: Text(
          'No photos',
          style: GoogleFonts.inter(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.md,
        80,
      ),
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
        final hasComment = photoComments.containsKey(photo.id);
        return GestureDetector(
          onTap: () => onPhotoTap(photo.id),
          onLongPress: () => onPhotoLongPress(photo.id),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            child: Stack(
              fit: StackFit.expand,
              children: [
                AdCachedImage(url: photo.url),

                if (state == PhotoState.selected)
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Theme.of(context).colorScheme.primary,
                        width: 2.5,
                      ),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                  ),

                if (state == PhotoState.revision)
                  Container(color: AppColors.statusRed.withValues(alpha: 0.18)),

                if (state == PhotoState.selected)
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.check,
                        color: Theme.of(context).colorScheme.onPrimary,
                        size: 14,
                      ),
                    ),
                  ),

                if (state == PhotoState.approved)
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.statusGreen.withValues(alpha: 0.88),
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(AppSpacing.radiusMd),
                          bottomRight: Radius.circular(AppSpacing.radiusMd),
                        ),
                      ),
                      child: Text(
                        'APPROVED',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),

                if (state == PhotoState.revision)
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.statusRed.withValues(alpha: 0.88),
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(AppSpacing.radiusMd),
                          bottomRight: Radius.circular(AppSpacing.radiusMd),
                        ),
                      ),
                      child: Text(
                        'REVISION',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),

                if (hasComment)
                  Positioned(
                    top: 6,
                    left: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.70),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.50),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.chat_bubble_rounded,
                            color: Theme.of(context).colorScheme.primary,
                            size: 10,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            'Note',
                            style: GoogleFonts.inter(
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ],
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
