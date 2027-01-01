import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';

class SectionAppBarFloatingShapes extends StatelessWidget {
  final bool isDark;

  const SectionAppBarFloatingShapes({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _FloatingShape(
          top: 30.h,
          right: 20.w,
          size: 120.w,
          duration: 2000,
          delay: 0,
          isDark: isDark,
        ),
        _FloatingShape(
          top: 120.h,
          left: 30.w,
          size: 80.w,
          duration: 2500,
          delay: 300,
          isDark: isDark,
        ),
        _FloatingShape(
          bottom: 40.h,
          right: 50.w,
          size: 100.w,
          duration: 2200,
          delay: 600,
          isDark: isDark,
        ),
      ],
    );
  }
}

class _FloatingShape extends StatelessWidget {
  final double? top;
  final double? bottom;
  final double? left;
  final double? right;
  final double size;
  final int duration;
  final int delay;
  final bool isDark;

  const _FloatingShape({
    this.top,
    this.bottom,
    this.left,
    this.right,
    required this.size,
    required this.duration,
    required this.delay,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final shapeColor = isDark ? ColorsManager.darkScaffold : Colors.white;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: duration),
      curve: Curves.easeInOutSine,
      builder: (context, value, child) {
        final yOffset = math.sin(value * 2 * math.pi) * 20;
        final rotation = value * 2 * math.pi;

        return Positioned(
          top: top != null ? top! + yOffset : null,
          bottom: bottom != null ? bottom! - yOffset : null,
          left: left,
          right: right,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: Duration(milliseconds: 800 + delay),
            curve: Curves.easeOut,
            builder: (context, fadeValue, _) {
              return Opacity(
                opacity: (0.08 * fadeValue).clamp(0.0, 1.0),
                child: Transform.rotate(
                  angle: rotation,
                  child: Container(
                    width: size,
                    height: size,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          shapeColor.withValues(alpha: 0.3),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
