import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class ShutterArcBackground extends StatelessWidget {
  const ShutterArcBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          // Atmospheric radial glow behind the arcs
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(0.7, 0.8),
                  radius: 1.1,
                  colors: [Color(0x0FE8151B), Colors.transparent],
                ),
              ),
            ),
          ),
          _arc(700),
          _arc(500),
          _arc(300),
        ],
      ),
    );
  }

  Widget _arc(double size) {
    return Positioned(
      bottom: -size * 0.4,
      right: -size * 0.3,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.08),
            width: 1.0,
          ),
        ),
      ),
    );
  }
}
