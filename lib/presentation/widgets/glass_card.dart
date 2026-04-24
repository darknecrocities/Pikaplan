import 'package:flutter/material.dart';
import '../../theme/pika_colors.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double opacity;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final Color? color;
  final bool showBorder;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.opacity = 1.0,
    this.width,
    this.height,
    this.borderRadius,
    this.color,
    this.showBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding ?? const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color ?? PikaColors.surface,
        borderRadius: borderRadius ?? BorderRadius.circular(16),
        border: showBorder ? Border.all(color: PikaColors.outline, width: 1.5) : null,
      ),
      child: child,
    );
  }
}
