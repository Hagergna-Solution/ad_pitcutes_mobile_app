import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(onPressed: () {}, child: const Text('Mark all read')),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        children: [
          _SectionLabel(label: 'TODAY'),
          _NotificationItem(
            icon: Icons.photo_library_outlined,
            iconBgColor: const Color(0xFF087F5B),
            title: 'Gallery ready',
            body:
                "Your photo gallery for the 'Summer Collection' shoot is now available.",
            time: '2h ago',
            isUnread: true,
          ),
          _NotificationItem(
            icon: Icons.payment_outlined,
            iconBgColor: const Color(0xFFE67700),
            title: 'Payment reminder',
            body:
                'You have a balance due of ETB 2,500 for Invoice #ADR-2026-0341.',
            time: '5h ago',
            isUnread: true,
          ),
          _SectionLabel(label: 'EARLIER'),
          _NotificationItem(
            icon: Icons.description_outlined,
            iconBgColor: const Color(0xFF1864AB),
            title: 'Document signed',
            body: 'Your production agreement for Campaign A has been signed.',
            time: 'Yesterday',
            isUnread: false,
          ),
          _NotificationItem(
            icon: Icons.check_circle_outline,
            iconBgColor: const Color(0xFF2B8A3E),
            title: 'Shoot confirmed',
            body:
                'Your Wedding Premiere session has been confirmed for Oct 24.',
            time: '2 days ago',
            isUnread: false,
          ),
          _NotificationItem(
            icon: Icons.star_outline,
            title: 'Feedback request',
            body: 'How was your recent shoot? Share your experience.',
            time: '3 days ago',
            isUnread: false,
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;

  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.8,
          color: AppColors.primary,
        ),
      ),
    );
  }
}

class _NotificationItem extends StatelessWidget {
  final IconData icon;
  final Color? iconBgColor;
  final String title;
  final String body;
  final String time;
  final bool isUnread;

  const _NotificationItem({
    required this.icon,
    this.iconBgColor,
    required this.title,
    required this.body,
    required this.time,
    required this.isUnread,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: isUnread
            ? AppColors.primaryContainer5
            : Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
          color: isUnread
              ? AppColors.primary.withValues(alpha: 0.25)
              : AppColors.outlineVariant,
        ),
        boxShadow: isUnread ? AppColors.cardGlowShadow : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBgColor ?? AppColors.primaryContainer20,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: iconBgColor != null ? Colors.white : AppColors.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      time,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  body,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          if (isUnread) ...[
            const SizedBox(width: 8),
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
