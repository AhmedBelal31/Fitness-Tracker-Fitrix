import 'package:cached_network_image/cached_network_image.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

class DetailsHeroOverlay extends StatelessWidget {
  final String imageUrl;
  final Animation<double> pulseAnimation;
  final AnimationController rotationController;
  final Widget placeholder;

  const DetailsHeroOverlay({
    super.key,
    required this.imageUrl,
    required this.pulseAnimation,
    required this.rotationController,
    required this.placeholder,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          child: AnimatedBuilder(
            animation: pulseAnimation,
            builder: (_, _) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      ColorsManager.primaryGreen.withValues(
                        alpha: 0.1 * pulseAnimation.value,
                      ),
                      ColorsManager.primaryGreen.withValues(
                        alpha: 0.3 * pulseAnimation.value,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        CachedNetworkImage(
          imageUrl: imageUrl,
          fit: BoxFit.cover,
          memCacheWidth: 1080,
          placeholder: (_, _) => placeholder,
          errorWidget: (_, _, _) => placeholder,
        ),
        RepaintBoundary(
          child: AnimatedBuilder(
            animation: rotationController,
            builder: (_, child) => Positioned(
              left: -100 + (rotationController.value * 500),
              child: child!,
            ),
            child: Transform.rotate(
              angle: 0.5,
              child: Container(
                width: 100,
                height: 500,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withValues(alpha: 0),
                      Colors.white.withValues(alpha: 0.3),
                      Colors.white.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
