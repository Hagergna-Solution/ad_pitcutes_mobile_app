import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import 'route_names.dart';

class MainShell extends StatelessWidget {
  final Widget child;

  const MainShell({super.key, required this.child});

  int _selectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/home')) return 1;
    if (location.startsWith('/orders')) return 2;
    if (location.startsWith('/gallery')) return 3;
    if (location.startsWith('/support')) return 4;
    return 0; // /portfolio
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = _selectedIndex(context);
    return Scaffold(
      body: child,
      bottomNavigationBar: _AureateBottomNav(
        selectedIndex: selectedIndex,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go(RouteNames.portfolio);
            case 1:
              context.go(RouteNames.home);
            case 2:
              context.go(RouteNames.orders);
            case 3:
              context.go(RouteNames.gallery);
            case 4:
              context.go(RouteNames.support);
          }
        },
      ),
    );
  }
}

class _AureateBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const _AureateBottomNav({required this.selectedIndex, required this.onTap});

  static const _items = [
    (Icons.explore_outlined, Icons.explore, 'Studio'),
    (Icons.home_outlined, Icons.home, 'My Order'),
    (Icons.receipt_long_outlined, Icons.receipt_long, 'Orders'),
    (Icons.collections_outlined, Icons.collections, 'Gallery'),
    (Icons.person_outline, Icons.person, 'Account'),
  ];

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(
              context,
            ).scaffoldBackgroundColor.withValues(alpha: 0.93),
            border: Border(
              top: BorderSide(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.16),
              ),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(4, 10, 4, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(_items.length, (index) {
                  final item = _items[index];
                  final isSelected = selectedIndex == index;
                  final fg = isSelected
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(
                          context,
                        ).colorScheme.onSurfaceVariant.withValues(alpha: 0.6);
                  return GestureDetector(
                    onTap: () => onTap(index),
                    behavior: HitTestBehavior.opaque,
                    child: SizedBox(
                      width: 60,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            height: 3,
                            width: isSelected ? 28 : 0,
                            margin: const EdgeInsets.only(bottom: 6),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusFull,
                              ),
                            ),
                          ),
                          Icon(
                            isSelected ? item.$2 : item.$1,
                            color: fg,
                            size: 22,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.$3,
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: fg,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Spacer widget for scrollable content to clear the bottom nav
class BottomNavSpacer extends StatelessWidget {
  const BottomNavSpacer({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(height: AppSpacing.bottomNavPadding);
  }
}

// Sticky bottom bar used by detail screens
class StickyBottomBar extends StatelessWidget {
  final Widget child;

  const StickyBottomBar({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        16,
        12,
        16,
        MediaQuery.of(context).padding.bottom + 12,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        border: Border(top: BorderSide(color: AppColors.cardBorder)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: child,
    );
  }
}
