import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

enum AdStatus { editing, progress, complete, ready, awaiting, revision }

/// Uppercase status badge with a colored dot.
class AdStatusPill extends StatelessWidget {
  final AdStatus status;
  final String? label;

  const AdStatusPill({super.key, required this.status, this.label});

  @override
  Widget build(BuildContext context) {
    final s = _styleFor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: s.background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: s.dot, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            (label ?? _defaultLabel(status)).toUpperCase(),
            style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.6,
              color: s.foreground,
            ),
          ),
        ],
      ),
    );
  }

  String _defaultLabel(AdStatus s) {
    switch (s) {
      case AdStatus.editing:
        return 'Editing';
      case AdStatus.progress:
        return 'In Progress';
      case AdStatus.complete:
        return 'Complete';
      case AdStatus.ready:
        return 'Ready';
      case AdStatus.awaiting:
        return 'Awaiting';
      case AdStatus.revision:
        return 'Revision';
    }
  }

  _PillStyle _styleFor(AdStatus s) {
    switch (s) {
      case AdStatus.editing:
        return _PillStyle(
          background: AppColors.statusEditing.withValues(alpha: 0.16),
          foreground: AppColors.statusEditingFg,
          dot: AppColors.statusEditing,
        );
      case AdStatus.progress:
        return _PillStyle(
          background: AppColors.statusProgress.withValues(alpha: 0.16),
          foreground: AppColors.statusProgressFg,
          dot: AppColors.statusProgress,
        );
      case AdStatus.complete:
      case AdStatus.ready:
        return _PillStyle(
          background: AppColors.statusComplete.withValues(alpha: 0.16),
          foreground: AppColors.statusCompleteFg,
          dot: AppColors.statusComplete,
        );
      case AdStatus.awaiting:
      case AdStatus.revision:
        return _PillStyle(
          background: AppColors.statusAwaiting.withValues(alpha: 0.14),
          foreground: AppColors.statusAwaitingFg,
          dot: AppColors.statusAwaiting,
        );
    }
  }
}

class _PillStyle {
  final Color background;
  final Color foreground;
  final Color dot;
  _PillStyle({
    required this.background,
    required this.foreground,
    required this.dot,
  });
}
