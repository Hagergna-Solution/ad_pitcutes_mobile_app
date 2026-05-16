import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Hexagonal-shutter mark, drawn as a 6-blade aperture inside a thin square.
class ShutterIcon extends StatelessWidget {
  final double size;
  final Color color;

  const ShutterIcon({super.key, this.size = 32, this.color = Colors.white});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _ShutterPainter(color),
    );
  }
}

class _ShutterPainter extends CustomPainter {
  final Color color;
  _ShutterPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final cx = s / 2;
    final cy = s / 2;
    final r = s * 0.34;

    // Outline square
    final rect = Rect.fromLTWH(1, s * 0.16, s - 2, s * 0.78);
    final outline = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.06;
    canvas.drawRect(rect, outline);

    // Aperture circle
    final apertureCenter = Offset(cx, cy + s * 0.04);
    final aperture = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.05;
    canvas.drawCircle(apertureCenter, r, aperture);

    // Six blade triangles
    for (int i = 0; i < 6; i++) {
      final a = (i * 60 - 90) * math.pi / 180;
      final a2 = ((i + 1) * 60 - 90) * math.pi / 180;
      final ai = ((i + 0.5) * 60 - 90) * math.pi / 180;
      final p = Path()
        ..moveTo(cx + math.cos(a) * r, apertureCenter.dy + math.sin(a) * r)
        ..lineTo(cx + math.cos(a2) * r, apertureCenter.dy + math.sin(a2) * r)
        ..lineTo(
          cx + math.cos(ai) * r * 0.42,
          apertureCenter.dy + math.sin(ai) * r * 0.42,
        )
        ..close();
      final fill = Paint()
        ..color = color.withValues(alpha: i.isOdd ? 0.95 : 0.78);
      canvas.drawPath(p, fill);
    }
  }

  @override
  bool shouldRepaint(_ShutterPainter old) => old.color != color;
}

/// Compact AD Pictures wordmark — black tile, shutter icon, divider, "AD"
/// over "PICTURES" in red, optional THINK · IMAGINE · CREATE strip.
class AdLogo extends StatelessWidget {
  final double width;
  final bool showTagline;
  const AdLogo({super.key, this.width = 110, this.showTagline = true});

  @override
  Widget build(BuildContext context) {
    final h = width * 0.40;
    return Container(
      width: width,
      height: h,
      padding: EdgeInsets.symmetric(horizontal: width * 0.06),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(3),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ShutterIcon(size: h * 0.62),
          SizedBox(width: width * 0.04),
          Container(
            width: 1,
            height: h * 0.7,
            color: Colors.white.withValues(alpha: 0.45),
          ),
          SizedBox(width: width * 0.04),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'AD',
                style: GoogleFonts.oswald(
                  fontSize: h * 0.42,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.6,
                  height: 0.95,
                ),
              ),
              Text(
                'PICTURES',
                style: GoogleFonts.oswald(
                  fontSize: h * 0.18,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.primary,
                  letterSpacing: h * 0.034,
                  height: 1.0,
                ),
              ),
              if (showTagline) ...[
                SizedBox(height: h * 0.04),
                Row(
                  children: [
                    Container(
                      width: h * 0.08,
                      height: 1,
                      color: Colors.white.withValues(alpha: 0.5),
                    ),
                    SizedBox(width: h * 0.05),
                    Text(
                      'THINK  IMAGINE  CREATE',
                      style: GoogleFonts.inter(
                        fontSize: h * 0.085,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.7),
                        letterSpacing: h * 0.015,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
