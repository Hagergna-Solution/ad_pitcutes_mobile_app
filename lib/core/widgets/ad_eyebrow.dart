import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Tiny uppercase tracking label that sits above a section heading.
class AdEyebrow extends StatelessWidget {
  final String text;
  final Color? color;
  final double fontSize;

  const AdEyebrow(this.text, {super.key, this.color, this.fontSize = 10});

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? Theme.of(context).colorScheme.primary;
    return Text(
      text.toUpperCase(),
      style: GoogleFonts.inter(
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        letterSpacing: fontSize * 0.28,
        color: effectiveColor,
      ),
    );
  }
}
