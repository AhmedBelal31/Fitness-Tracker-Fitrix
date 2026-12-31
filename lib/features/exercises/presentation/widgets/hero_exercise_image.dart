import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'hero_image/hero_animated_placeholder.dart';
import 'hero_image/hero_image_overlay.dart';

class HeroExerciseImage extends StatefulWidget {
  final String heroTag;
  final String? imageUrl;

  const HeroExerciseImage({
    super.key,
    required this.heroTag,
    required this.imageUrl,
  });

  @override
  State<HeroExerciseImage> createState() => _HeroExerciseImageState();
}

class _HeroExerciseImageState extends State<HeroExerciseImage>
    with TickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final AnimationController _rotationController;
  late final AnimationController _scaleController;
  late final Animation<double> _pulseAnimation;
  late final Animation<double> _rotationAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _rotationController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();
    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 2 * math.pi,
    ).animate(_rotationController);
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..forward();
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeOutBack),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _rotationController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final placeholder = HeroAnimatedPlaceholder(
      scaleController: _scaleController,
      scaleAnimation: _scaleAnimation,
      pulseController: _pulseController,
      pulseAnimation: _pulseAnimation,
      rotationController: _rotationController,
      rotationAnimation: _rotationAnimation,
    );
    final url = widget.imageUrl;

    return Hero(
      tag: widget.heroTag,
      child: Material(
        type: MaterialType.transparency,
        child: url != null && url.isNotEmpty
            ? HeroImageOverlay(
                imageUrl: url,
                pulseAnimation: _pulseAnimation,
                rotationController: _rotationController,
                placeholder: placeholder,
              )
            : placeholder,
      ),
    );
  }
}
