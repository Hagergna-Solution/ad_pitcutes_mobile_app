import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/widgets/ad_cached_image.dart';

// Shared order data model used by both the list and detail pages.
class OrderData {
  final String id;
  final String name;
  final String imageUrl;
  final String shootDate;
  final String currentPhase;
  final String deliveryDate;

  const OrderData({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.shootDate,
    required this.currentPhase,
    required this.deliveryDate,
  });
}

const kAllOrders = [
  OrderData(
    id: 'ORD-2024-0051',
    name: 'Wedding · Sara & Yonas',
    imageUrl:
        'https://images.unsplash.com/photo-1606216794074-735e91aa2c92?w=200',
    shootDate: 'Oct 24, 2025',
    currentPhase: 'Editing in Progress',
    deliveryDate: 'Mar 10, 2025',
  ),
  OrderData(
    id: 'ORD-2025-0188',
    name: 'Fashion Editorial',
    imageUrl:
        'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=200',
    shootDate: 'Jan 12, 2026',
    currentPhase: 'Post-Production',
    deliveryDate: 'Feb 28, 2026',
  ),
];

class ProjectStatusDetailPage extends StatefulWidget {
  final String projectId;

  const ProjectStatusDetailPage({super.key, required this.projectId});

  @override
  State<ProjectStatusDetailPage> createState() =>
      _ProjectStatusDetailPageState();
}

class _ProjectStatusDetailPageState extends State<ProjectStatusDetailPage> {
  late int _currentIndex;

  static const _timelineSteps = [
    (
      label: 'Order Placed',
      time: 'Oct 20, 2025 • 10:30 AM',
      done: true,
      current: false,
    ),
    (label: 'Prep Reminder', time: 'Oct 22, 2025', done: true, current: false),
    (
      label: 'Session In Progress',
      time: 'Oct 24, 2025',
      done: true,
      current: false,
    ),
    (
      label: 'Session Completed',
      time: 'Oct 24, 2025 • 9:00 PM',
      done: true,
      current: false,
    ),
    (label: 'Editing', time: 'Current Phase', done: false, current: true),
    (label: 'Quality Review', time: 'Upcoming', done: false, current: false),
    (
      label: 'Ready for Proofing',
      time: 'Upcoming',
      done: false,
      current: false,
    ),
    (label: 'Final Delivery', time: 'Upcoming', done: false, current: false),
  ];

  @override
  void initState() {
    super.initState();
    final idx = kAllOrders.indexWhere((o) => o.id == widget.projectId);
    _currentIndex = idx >= 0 ? idx : 0;
  }

  OrderData get _order => kAllOrders[_currentIndex];

  void _goToPrev() {
    if (_currentIndex > 0) setState(() => _currentIndex--);
  }

  void _goToNext() {
    if (_currentIndex < kAllOrders.length - 1) setState(() => _currentIndex++);
  }

  @override
  Widget build(BuildContext context) {
    final hasPrev = _currentIndex > 0;
    final hasNext = _currentIndex < kAllOrders.length - 1;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBar(
          title: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _order.id,
                style: GoogleFonts.robotoMono(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              Text(
                '${_currentIndex + 1} of ${kAllOrders.length}',
                style: GoogleFonts.inter(
                  fontSize: 10,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(),
          ),
          actions: [
            // Order switcher arrows
            IconButton(
              icon: Icon(
                Icons.chevron_left,
                color: hasPrev
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(
                        context,
                      ).colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
              ),
              tooltip: hasPrev ? 'Previous order' : null,
              onPressed: hasPrev ? _goToPrev : null,
            ),
            IconButton(
              icon: Icon(
                Icons.chevron_right,
                color: hasNext
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(
                        context,
                      ).colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
              ),
              tooltip: hasNext ? 'Next order' : null,
              onPressed: hasNext ? _goToNext : null,
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          // Order switcher pill row
          if (kAllOrders.length > 1) ...[
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(kAllOrders.length, (i) {
                  final order = kAllOrders[i];
                  final isSelected = i == _currentIndex;
                  return GestureDetector(
                    onTap: () => setState(() => _currentIndex = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(
                                context,
                              ).colorScheme.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusFull,
                        ),
                        border: Border.all(
                          color: isSelected
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(
                                  context,
                                ).colorScheme.primary.withValues(alpha: 0.16),
                        ),
                      ),
                      child: Text(
                        order.id,
                        style: GoogleFonts.robotoMono(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8,
                          color: isSelected
                              ? Colors.white
                              : Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
          ],

          // Project card
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).cardTheme.color,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(color: AppColors.outlineVariant),
              boxShadow: AppColors.cardGlowShadow,
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppSpacing.radiusLg),
                    bottomLeft: Radius.circular(AppSpacing.radiusLg),
                  ),
                  child: SizedBox(
                    width: 100,
                    height: 100,
                    child: AdCachedImage(url: _order.imageUrl),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _order.name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          'Shoot Date: ${_order.shootDate}',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryContainer20,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'Order #${_order.id}',
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextButton(
                          onPressed: () => context.push('/chat/${_order.id}'),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text('Message Studio →'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Current phase box
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: const BoxDecoration(
                color: AppColors.primaryContainer5,
                border: Border(
                  left: BorderSide(color: AppColors.primary, width: 4),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.edit_note,
                    color: AppColors.primary,
                    size: 28,
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CURRENT PHASE',
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                          color: AppColors.primary,
                        ),
                      ),
                      Text(
                        _order.currentPhase,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        'Delivers ${_order.deliveryDate}',
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          Text(
            'Project Timeline',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppSpacing.md),

          // Timeline
          ...List.generate(_timelineSteps.length, (index) {
            final step = _timelineSteps[index];
            final isLast = index == _timelineSteps.length - 1;
            return _TimelineItem(
              label: step.label,
              time: step.time,
              isDone: step.done,
              isCurrent: step.current,
              isLast: isLast,
            );
          }),

          const SizedBox(height: AppSpacing.xl),
          _ProjectActions(orderId: _order.id),
          const SizedBox(height: AppSpacing.bottomNavPadding),
        ],
      ),
    );
  }
}

// ─── Action row ───────────────────────────────────────────────────────────────

class _ProjectActions extends StatelessWidget {
  final String orderId;
  const _ProjectActions({required this.orderId});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ACTIONS',
          style: GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
            letterSpacing: 2.0,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(
              child: _ActionButton(
                icon: Icons.photo_library_outlined,
                label: 'Gallery',
                color: const Color(0xFF1565C0),
                onTap: () => context.push('/orders/$orderId/gallery'),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _ActionButton(
                icon: Icons.chat_bubble_outline,
                label: 'Studio Chat',
                color: AppColors.primary,
                onTap: () => context.push('/chat/$orderId'),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _ActionButton(
                icon: Icons.star_outline,
                label: 'Feedback',
                color: AppColors.statusGreen,
                onTap: () =>
                    context.push('${RouteNames.feedback}?orderId=$orderId'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: color.withValues(alpha: 0.25)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 5),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Timeline item ────────────────────────────────────────────────────────────

class _TimelineItem extends StatelessWidget {
  final String label;
  final String time;
  final bool isDone;
  final bool isCurrent;
  final bool isLast;

  const _TimelineItem({
    required this.label,
    required this.time,
    required this.isDone,
    this.isCurrent = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: isDone
                    ? AppColors.primary
                    : isCurrent
                    ? AppColors.primaryContainer20
                    : AppColors.primaryContainer5,
                shape: BoxShape.circle,
                border: isCurrent
                    ? Border.all(color: AppColors.primary, width: 2.5)
                    : null,
                boxShadow: isCurrent
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.40),
                          blurRadius: 10,
                        ),
                      ]
                    : null,
              ),
              child: Icon(
                isDone
                    ? Icons.check
                    : isCurrent
                    ? Icons.schedule
                    : Icons.radio_button_unchecked,
                size: 14,
                color: isDone ? AppColors.onPrimary : AppColors.primary,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 36,
                color: isDone ? AppColors.primary : AppColors.outlineVariant,
              ),
          ],
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w500,
                    color: isCurrent
                        ? AppColors.primary
                        : Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                Text(
                  time,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                if (!isLast) const SizedBox(height: AppSpacing.sm),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
