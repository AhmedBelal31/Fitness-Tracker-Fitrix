import 'dart:math' as math;

import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../empty_notifications_particles_painter.dart';
import '../enhanced_3d_bell_painter.dart';

class AnimatedNotificationBell extends StatefulWidget {
  const AnimatedNotificationBell({super.key});

  @override
  State<AnimatedNotificationBell> createState() =>
      _AnimatedNotificationBellState();
}

class _AnimatedNotificationBellState extends State<AnimatedNotificationBell>
    with TickerProviderStateMixin {
  late final AnimationController _floatController;
  late final AnimationController _rotateController;
  late final AnimationController _particleController;
  late final AnimationController _shimmerController;

  late final Animation<double> _floatAnimation;
  late final Animation<double> _rotateAnimation;
  late final Animation<double> _particleAnimation;
  late final Animation<double> _shimmerAnimation;

  late final List<Particle> _particles;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    )..repeat(reverse: true);
    _floatAnimation = Tween<double>(begin: -15, end: 15).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );
    _rotateController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();
    _rotateAnimation = Tween<double>(begin: -0.05, end: 0.05).animate(
      CurvedAnimation(parent: _rotateController, curve: Curves.easeInOut),
    );
    _particleController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();
    _particleAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(_particleController);
    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();
    _shimmerAnimation = Tween<double>(begin: -1, end: 2).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.easeInOut),
    );
    final random = math.Random();
    _particles = List.generate(
      20,
      (_) => Particle(
        x: random.nextDouble() * 200 - 100,
        y: random.nextDouble() * 200 - 100,
        size: random.nextDouble() * 3 + 1,
        speed: random.nextDouble() * 0.5 + 0.2,
        angle: random.nextDouble() * math.pi * 2,
      ),
    );
  }

  @override
  void dispose() {
    _floatController.dispose();
    _rotateController.dispose();
    _particleController.dispose();
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final secondaryGreen = ColorsManager.getSecondaryGreen(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: Listenable.merge([
          _floatController,
          _rotateController,
          _particleController,
          _shimmerController,
        ]),
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(0, _floatAnimation.value),
            child: Transform.rotate(
              angle: _rotateAnimation.value,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CustomPaint(
                    size: Size(250.w, 250.h),
                    painter: ParticlesPainter(
                      particles: _particles,
                      animationValue: _particleAnimation.value,
                      primaryColor: primaryGreen,
                    ),
                  ),
                  CustomPaint(
                    size: Size(200.w, 200.h),
                    painter: Enhanced3DBellPainter(
                      primaryColor: primaryGreen,
                      secondaryColor: secondaryGreen,
                      isDark: isDark,
                      shimmerValue: _shimmerAnimation.value,
                    ),
                  ),
                  Container(
                    width: 200.w,
                    height: 200.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: primaryGreen.withValues(alpha: 0.3),
                          blurRadius: 40,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
