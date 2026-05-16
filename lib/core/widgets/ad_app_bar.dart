import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class AdAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showBrandTitle;
  final List<Widget>? actions;
  final Widget? leading;
  final bool showBackButton;

  const AdAppBar({
    super.key,
    this.title,
    this.showBrandTitle = false,
    this.actions,
    this.leading,
    this.showBackButton = true,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      leading:
          leading ??
          (showBackButton && Navigator.of(context).canPop()
              ? IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                )
              : null),
      title: showBrandTitle
          ? Text(
              'ADPICTURES',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.primary,
                letterSpacing: 3.0,
              ),
            )
          : title != null
          ? Text(title!)
          : null,
      centerTitle: true,
      actions: actions,
    );
  }
}
