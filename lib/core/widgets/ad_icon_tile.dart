import 'package:flutter/material.dart';

/// Small colored rounded tile that holds a white icon — used on dashboard
/// quick-actions and elsewhere where category color is meaningful.
class AdIconTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final double radius;

  const AdIconTile({
    super.key,
    required this.icon,
    required this.color,
    this.size = 40,
    this.radius = 10,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.25),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Icon(icon, color: Colors.white, size: size * 0.55),
    );
  }
}
