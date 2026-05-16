import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

/// Circular progress ring with a flame-gradient stroke (red → orange → yellow)
/// that animates from 0 to `value` on mount.
class AdProgressRing extends StatefulWidget {
  final double value; // 0..100
  final double size;
  final double stroke;
  final Widget? child;
  final Duration duration;

  const AdProgressRing({
    super.key,
    required this.value,
    this.size = 120,
    this.stroke = 8,
    this.child,
    this.duration = const Duration(milliseconds: 1200),
  });

  @override
  State<AdProgressRing> createState() => _AdProgressRingState();
}

class _AdProgressRingState extends State<AdProgressRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.duration);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    _ctrl.forward();
  }

  @override
  void didUpdateWidget(covariant AdProgressRing oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _ctrl
        ..reset()
        ..forward();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _anim,
            builder: (_, _) => CustomPaint(
              size: Size.square(widget.size),
              painter: _RingPainter(
                context: context,
                progress: (widget.value.clamp(0, 100) / 100) * _anim.value,
                stroke: widget.stroke,
              ),
            ),
          ),
          if (widget.child != null) widget.child!,
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final BuildContext context;
  final double progress; // 0..1
  final double stroke;
  _RingPainter({
    required this.context,
    required this.progress,
    required this.stroke,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.width - stroke) / 2;

    final track = Paint()
      ..color = Theme.of(context).colorScheme.outlineVariant
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    canvas.drawCircle(center, radius, track);

    if (progress <= 0) return;

    final rect = Rect.fromCircle(center: center, radius: radius);
    final gradient = SweepGradient(
      startAngle: -math.pi / 2,
      endAngle: 3 * math.pi / 2,
      colors: const [
        AppColors.flameMid,
        AppColors.flameWarm,
        AppColors.flameEnd,
        AppColors.flameMid,
      ],
      stops: const [0.0, 0.5, 0.95, 1.0],
    );
    final fg = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * progress, false, fg);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.stroke != stroke;
}
