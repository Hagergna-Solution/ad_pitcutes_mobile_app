import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';

enum BadgeType {
  signed,
  paid,
  pending,
  approved,
  revision,
  selected,
  inProgress,
  booked,
}

class StatusBadge extends StatelessWidget {
  final BadgeType type;
  final String? customLabel;

  const StatusBadge({super.key, required this.type, this.customLabel});

  String get _label {
    if (customLabel != null) return customLabel!;
    switch (type) {
      case BadgeType.signed:
        return 'SIGNED';
      case BadgeType.paid:
        return 'PAID';
      case BadgeType.pending:
        return 'PENDING';
      case BadgeType.approved:
        return 'APPROVED';
      case BadgeType.revision:
        return 'REVISION';
      case BadgeType.selected:
        return 'SELECTED';
      case BadgeType.inProgress:
        return 'IN PROGRESS';
      case BadgeType.booked:
        return 'BOOKED';
    }
  }

  Color get _bgColor {
    switch (type) {
      case BadgeType.signed:
      case BadgeType.selected:
        return AppColors.primaryContainer20;
      case BadgeType.paid:
      case BadgeType.approved:
        return AppColors.statusGreen.withValues(alpha: 0.15);
      case BadgeType.pending:
      case BadgeType.booked:
        return AppColors.statusOrange.withValues(alpha: 0.15);
      case BadgeType.revision:
        return AppColors.statusRed.withValues(alpha: 0.15);
      case BadgeType.inProgress:
        return AppColors.primaryContainer20;
    }
  }

  Color get _textColor {
    switch (type) {
      case BadgeType.signed:
      case BadgeType.selected:
      case BadgeType.inProgress:
        return AppColors.primary;
      case BadgeType.paid:
      case BadgeType.approved:
        return AppColors.statusGreen;
      case BadgeType.pending:
      case BadgeType.booked:
        return AppColors.statusOrange;
      case BadgeType.revision:
        return AppColors.statusRed;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: _bgColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Text(
        _label,
        style: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5,
          color: _textColor,
        ),
      ),
    );
  }
}
