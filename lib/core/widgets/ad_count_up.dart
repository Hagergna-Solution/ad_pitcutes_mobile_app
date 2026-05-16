import 'package:flutter/material.dart';

/// Animated count-up that interpolates from 0 to [to] on mount.
class AdCountUp extends StatefulWidget {
  final double to;
  final Duration duration;
  final int decimals;
  final String prefix;
  final String suffix;
  final TextStyle? style;

  const AdCountUp({
    super.key,
    required this.to,
    this.duration = const Duration(milliseconds: 1200),
    this.decimals = 0,
    this.prefix = '',
    this.suffix = '',
    this.style,
  });

  @override
  State<AdCountUp> createState() => _AdCountUpState();
}

class _AdCountUpState extends State<AdCountUp>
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
  void didUpdateWidget(covariant AdCountUp oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.to != widget.to) {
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

  String _format(double v) {
    final s = v.toStringAsFixed(widget.decimals);
    final parts = s.split('.');
    final whole = parts[0];
    final buf = StringBuffer();
    for (int i = 0; i < whole.length; i++) {
      if (i != 0 && (whole.length - i) % 3 == 0) buf.write(',');
      buf.write(whole[i]);
    }
    final body = parts.length > 1
        ? '${buf.toString()}.${parts[1]}'
        : buf.toString();
    return '${widget.prefix}$body${widget.suffix}';
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, _) {
        return Text(_format(widget.to * _anim.value), style: widget.style);
      },
    );
  }
}
