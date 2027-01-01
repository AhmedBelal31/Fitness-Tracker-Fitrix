import 'dart:math' as math;

import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'empty_state_particles_painter.dart';

class EmptyStateAnimatedIcon extends StatefulWidget {
  final IconData icon;

  const EmptyStateAnimatedIcon({super.key, required this.icon});

  @override
  State<EmptyStateAnimatedIcon> createState() => _EmptyStateAnimatedIconState();
}

class _EmptyStateAnimatedIconState extends State<EmptyStateAnimatedIcon>
    with TickerProviderStateMixin {
  late final AnimationController _floatController;
  late final AnimationController _particleController;
  late final Animation<double> _floatAnimation;
  late final Animation<double> _particleAnimation;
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
    _particleController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();
    _particleAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(_particleController);

    final random = math.Random();
    _particles = List.generate(
      15,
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
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return AnimatedBuilder(
      animation: Listenable.merge([_floatController, _particleController]),
      builder: (_, child) {
        return Transform.translate(
          offset: Offset(0, _floatAnimation.value),
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size(200.w, 200.h),
                painter: ParticlesPainter(
                  particles: _particles,
                  animationValue: _particleAnimation.value,
                  primaryColor: primaryGreen,
                ),
              ),
              child!,
              Container(
                width: 120.w,
                height: 120.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: primaryGreen.withValues(alpha: 0.2),
                      blurRadius: 30,
                      spreadRadius: 10,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
      child: Icon(
        widget.icon,
        size: 100.sp,
        color: primaryGreen.withValues(alpha: 0.3),
      ),
    );
  }
}
