import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../../../../../core/theming/app_colors.dart';
import 'animated_icon/fitness_icon_glow_ring.dart';
import 'animated_icon/fitness_icon_particles.dart';

class PulsingFitnessIcon extends StatefulWidget {
  final double size;
  final double iconSize;

  const PulsingFitnessIcon({super.key, this.size = 100, this.iconSize = 50});

  @override
  State<PulsingFitnessIcon> createState() => _PulsingFitnessIconState();
}

class _PulsingFitnessIconState extends State<PulsingFitnessIcon>
    with TickerProviderStateMixin {
  late final AnimationController _rotationController;
  late final AnimationController _pulseController;
  late final AnimationController _particleController;
  late final Animation<double> _rotationAnimation;
  late final Animation<double> _pulseAnimation;
  late final Animation<double> _particleAnimation;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    _particleController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();

    _rotationAnimation = Tween<double>(begin: 0.0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _rotationController, curve: Curves.linear),
    );
    _pulseAnimation = Tween<double>(begin: 0.9, end: 1.1).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _particleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _particleController, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _pulseController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return AnimatedBuilder(
      animation: Listenable.merge([_pulseController, _particleController]),
      builder: (context, child) {
        final pulse = _pulseAnimation.value;
        return SizedBox(
          width: widget.size + 60,
          height: widget.size + 60,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (isDark) ...[
                FitnessIconParticles(
                  size: widget.size,
                  animationValue: _particleAnimation.value,
                ),
                FitnessIconGlowRing(size: widget.size, pulseValue: pulse),
              ],
              Transform.scale(
                scale: pulse,
                child: Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: ColorsManager.getLogoGradient(context),
                    boxShadow: [
                      BoxShadow(
                        color: primaryGreen.withValues(
                          alpha: (isDark ? 0.4 : 0.3) * pulse,
                        ),
                        blurRadius: (isDark ? 30 : 25) * pulse,
                        spreadRadius: (isDark ? 4 : 3) * pulse,
                        offset: isDark ? Offset.zero : const Offset(0, 8),
                      ),
                      if (isDark)
                        BoxShadow(
                          color: ColorsManager.darkAccentGreen.withValues(
                            alpha: 0.2 * pulse,
                          ),
                          blurRadius: 15 * pulse,
                          spreadRadius: pulse,
                        ),
                    ],
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: isDark
                          ? Border.all(
                              color: ColorsManager.darkAccentGreen.withValues(
                                alpha: 0.3,
                              ),
                              width: 2,
                            )
                          : null,
                    ),
                    child: AnimatedBuilder(
                      animation: _rotationController,
                      builder: (context, icon) => Transform.rotate(
                        angle: _rotationAnimation.value,
                        child: icon,
                      ),
                      child: child,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
      child: Icon(
        Icons.fitness_center,
        size: widget.iconSize,
        color: isDark ? ColorsManager.darkScaffold : ColorsManager.whiteText,
      ),
    );
  }
}
