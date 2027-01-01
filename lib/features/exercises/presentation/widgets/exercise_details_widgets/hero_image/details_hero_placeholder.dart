import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailsHeroPlaceholder extends StatelessWidget {
  final AnimationController scaleController;
  final Animation<double> scaleAnimation;
  final AnimationController pulseController;
  final Animation<double> pulseAnimation;
  final AnimationController rotationController;
  final Animation<double> rotationAnimation;

  const DetailsHeroPlaceholder({
    super.key,
    required this.scaleController,
    required this.scaleAnimation,
    required this.pulseController,
    required this.pulseAnimation,
    required this.rotationController,
    required this.rotationAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: scaleController,
      builder: (_, child) =>
          Transform.scale(scale: scaleAnimation.value, child: child),
      child: Container(
        decoration: const BoxDecoration(gradient: ColorsManager.cardGradient),
        child: Center(
          child: AnimatedBuilder(
            animation: Listenable.merge([pulseController, rotationController]),
            builder: (_, child) {
              return Transform.scale(
                scale: pulseAnimation.value,
                child: Transform.rotate(
                  angle: rotationAnimation.value,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 120.w,
                        height: 120.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withValues(
                                alpha: 0.3 * pulseAnimation.value,
                              ),
                              blurRadius: 30,
                              spreadRadius: 10,
                            ),
                          ],
                        ),
                      ),
                      child!,
                    ],
                  ),
                ),
              );
            },
            child: Icon(
              Icons.fitness_center,
              size: 100.sp,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
