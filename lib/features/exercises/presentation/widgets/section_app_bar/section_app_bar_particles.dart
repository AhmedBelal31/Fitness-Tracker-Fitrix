import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';

class SectionAppBarParticles extends StatelessWidget {
  final bool isDark;

  const SectionAppBarParticles({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final particleColor = isDark ? ColorsManager.darkScaffold : Colors.white;
    final centerX = MediaQuery.of(context).size.width / 2;
    final radius = 150.w;

    return Stack(
      children: List.generate(12, (index) {
        final angle = (index * 30.0) * math.pi / 180;

        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: Duration(milliseconds: 1500 + (index * 100)),
          curve: Curves.easeOut,
          builder: (context, value, child) {
            final xOffset = math.cos(angle) * radius * value;
            final yOffset = math.sin(angle) * radius * value;

            return Positioned(
              left: centerX + xOffset - 3.w,
              top: 120.h + yOffset - 3.w,
              child: Opacity(
                opacity: (1 - value).clamp(0.0, 0.6),
                child: Container(
                  width: 6.w,
                  height: 6.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: particleColor,
                    boxShadow: [
                      BoxShadow(
                        color: particleColor.withValues(alpha: 0.6),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
