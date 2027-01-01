import 'dart:math';

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/helpers/celebration_prefs.dart';
import '../../../../core/services/sound_service.dart';
import 'celebration/celebration_card.dart';
import 'celebration/celebration_confetti.dart';

class CelebrationOverlay extends StatefulWidget {
  final String message;
  final double progressPercent;
  final VoidCallback onDismiss;

  const CelebrationOverlay({
    super.key,
    required this.message,
    required this.progressPercent,
    required this.onDismiss,
  });

  @override
  State<CelebrationOverlay> createState() => _CelebrationOverlayState();
}

class _CelebrationOverlayState extends State<CelebrationOverlay>
    with SingleTickerProviderStateMixin {
  late final ConfettiController _confettiController;
  late final AnimationController _animationController;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _slideAnimation;

  bool _dontShowAgain = false;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    );
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );
    _slideAnimation = Tween<double>(begin: 50.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.2, 0.8, curve: Curves.easeOutCubic),
      ),
    );

    SoundService.instance.playSound('assets/sounds/celebrate.mp3', volume: 0.7);
    HapticFeedback.mediumImpact();
    _animationController.forward();
    _confettiController.play();

    Future.delayed(const Duration(seconds: 6), () {
      if (mounted) _dismiss();
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _dismiss() async {
    if (_dontShowAgain) {
      await CelebrationPrefs.setCelebrationDisabled(true);
    }
    if (!mounted) return;
    await _animationController.reverse();
    widget.onDismiss();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          GestureDetector(
            onTap: _dismiss,
            child: AnimatedBuilder(
              animation: _fadeAnimation,
              builder: (_, _) => Container(
                color: Colors.black.withValues(
                  alpha: 0.7 * _fadeAnimation.value,
                ),
              ),
            ),
          ),
          CelebrationConfetti(
            controller: _confettiController,
            alignment: Alignment.topCenter,
            blastDirection: pi * 1.5,
          ),
          CelebrationConfetti(
            controller: _confettiController,
            alignment: Alignment.topLeft,
            blastDirection: pi * 1.75,
          ),
          CelebrationConfetti(
            controller: _confettiController,
            alignment: Alignment.topRight,
            blastDirection: pi * 1.25,
          ),
          Center(
            child: AnimatedBuilder(
              animation: _animationController,
              builder: (_, child) => Transform.scale(
                scale: _scaleAnimation.value,
                child: Transform.translate(
                  offset: Offset(0, _slideAnimation.value),
                  child: Opacity(opacity: _fadeAnimation.value, child: child),
                ),
              ),
              child: CelebrationCard(
                message: widget.message,
                progressPercent: widget.progressPercent,
                dontShowAgain: _dontShowAgain,
                onToggleDontShowAgain: () =>
                    setState(() => _dontShowAgain = !_dontShowAgain),
                onDismiss: _dismiss,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
