import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RecordHeroParticles extends StatelessWidget {
  final double progress;

  const RecordHeroParticles({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final centerX = MediaQuery.of(context).size.width / 2;
    final centerY = 200.h / 2;
    final distance = 120.w * progress;
    final opacity = (1 - progress).clamp(0.0, 0.6);

    return Stack(
      children: List.generate(8, (index) {
        final angle = (index * math.pi * 2) / 8 + progress * math.pi * 2;
        return Positioned(
          left: centerX + math.cos(angle) * distance,
          top: centerY + math.sin(angle) * distance,
          child: Opacity(
            opacity: opacity,
            child: Container(
              width: 8.w,
              height: 8.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withValues(alpha: 0.5),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
