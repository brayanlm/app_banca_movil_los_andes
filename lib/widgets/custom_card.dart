import 'dart:ui';
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class CustomCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final Gradient? gradient;
  final double? elevation;
  final double? borderRadius;
  final VoidCallback? onTap;
  final bool glass;
  final bool showBorder;

  const CustomCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.color,
    this.gradient,
    this.elevation,
    this.borderRadius,
    this.onTap,
    this.glass = false,
    this.showBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveElevation = elevation ?? (gradient != null ? 4 : 2);
    final effectiveRadius = borderRadius ?? 20;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveColor = color ?? (isDark ? const Color(0xFF1E293B) : Colors.white);

    if (glass) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(effectiveRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            margin: margin ?? EdgeInsets.zero,
            decoration: BoxDecoration(
              color: (isDark ? Colors.white : Colors.white).withValues(alpha: 0.08),
              gradient: gradient,
              borderRadius: BorderRadius.circular(effectiveRadius),
              border: Border.all(
                color: (isDark ? Colors.white : Colors.white).withValues(alpha: 0.12),
              ),
            ),
            child: Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(effectiveRadius),
              child: InkWell(
                borderRadius: BorderRadius.circular(effectiveRadius),
                onTap: onTap,
                child: Padding(
                  padding: padding ?? const EdgeInsets.all(16),
                  child: child,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      margin: margin ?? EdgeInsets.zero,
      decoration: BoxDecoration(
        color: effectiveColor,
        gradient: gradient,
        borderRadius: BorderRadius.circular(effectiveRadius),
        border: showBorder ? Border.all(color: AppColors.divider, width: 0.5) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: effectiveElevation * 5,
            offset: Offset(0, effectiveElevation * 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(effectiveRadius),
        child: InkWell(
          borderRadius: BorderRadius.circular(effectiveRadius),
          onTap: onTap,
          child: Padding(
            padding: padding ?? const EdgeInsets.all(16),
            child: child,
          ),
        ),
      ),
    );
  }
}
