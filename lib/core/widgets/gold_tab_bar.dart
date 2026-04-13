import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class GoldTabBar extends StatelessWidget implements PreferredSizeWidget {
  final List<Tab> tabs;
  final TabController? controller;

  const GoldTabBar({super.key, required this.tabs, this.controller});

  @override
  Size get preferredSize => const Size.fromHeight(kTextTabBarHeight);

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: controller,
      tabs: tabs,
      labelColor: AppColors.primary,
      unselectedLabelColor: AppColors.onSurfaceVariant,
      indicator: const UnderlineTabIndicator(
        borderSide: BorderSide(color: AppColors.primary, width: 2),
      ),
      dividerColor: AppColors.outlineVariant,
      isScrollable: tabs.length > 4,
      tabAlignment: tabs.length > 4 ? TabAlignment.start : TabAlignment.fill,
    );
  }
}
