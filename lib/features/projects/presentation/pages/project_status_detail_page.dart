import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/ad_app_bar.dart';
import '../../../../core/widgets/ad_cached_image.dart';

class ProjectStatusDetailPage extends StatelessWidget {
  final String projectId;

  const ProjectStatusDetailPage({super.key, required this.projectId});

  static const _timelineSteps = [
    (label: 'Order Placed', time: 'Oct 20, 2025 • 10:30 AM', done: true, current: false),
    (label: 'Prep Reminder', time: 'Oct 22, 2025', done: true, current: false),
    (label: 'Session In Progress', time: 'Oct 24, 2025', done: true, current: false),
    (label: 'Session Completed', time: 'Oct 24, 2025 • 9:00 PM', done: true, current: false),
    (label: 'Editing', time: 'Current Phase', done: false, current: true),
    (label: 'Quality Review', time: 'Upcoming', done: false, current: false),
    (label: 'Ready for Proofing', time: 'Upcoming', done: false, current: false),
    (label: 'Final Delivery', time: 'Upcoming', done: false, current: false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AdAppBar(title: 'Project #AD-8821'),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          // Project card
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).cardTheme.color,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(color: AppColors.outlineVariant),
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
                    child: AdCachedImage(
                      url: 'https://images.unsplash.com/photo-1606216794074-735e91aa2c92?w=200',
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Wedding Highlights',
                            style: Theme.of(context).textTheme.titleMedium),
                        Text('Shoot Date: Oct 24, 2025',
                            style: GoogleFonts.inter(
                                fontSize: 12,
                                color: AppColors.onSurfaceVariant)),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.primaryContainer20,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'Order #AD-8821',
                            style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary),
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text('Contact Studio →'),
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
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.primaryContainer5,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(color: AppColors.primary, width: 1.5),
            ),
            child: Row(
              children: [
                const Icon(Icons.edit_note, color: AppColors.primary, size: 28),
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
                      'Editing in Progress',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          Text('Project Timeline',
              style: Theme.of(context).textTheme.titleLarge),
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
          const SizedBox(height: AppSpacing.bottomNavPadding),
        ],
      ),
    );
  }
}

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
                    ? Border.all(color: AppColors.primary, width: 2)
                    : null,
              ),
              child: Icon(
                isDone
                    ? Icons.check
                    : isCurrent
                        ? Icons.schedule
                        : Icons.radio_button_unchecked,
                size: 14,
                color: isDone
                    ? AppColors.onPrimary
                    : AppColors.primary,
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
                      fontSize: 11, color: AppColors.onSurfaceVariant),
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
