import 'package:flutter/material.dart';
import '../../../data/achievements_models.dart';
import 'record_hero_card_body.dart';
import 'record_hero_particles.dart';

class RecordDetailHeroCard extends StatefulWidget {
  final MilestoneModel milestone;

  const RecordDetailHeroCard({super.key, required this.milestone});

  @override
  State<RecordDetailHeroCard> createState() => _RecordDetailHeroCardState();
}

class _RecordDetailHeroCardState extends State<RecordDetailHeroCard>
    with TickerProviderStateMixin {
  late final AnimationController _heroController;
  late final AnimationController _particleController;
  late final AnimationController _pulseController;

  late final Animation<double> _scaleAnimation;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _slideAnimation;
  late final Animation<double> _rotateAnimation;
  late final Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _heroController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _particleController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _heroController, curve: Curves.elasticOut),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _heroController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );
    _slideAnimation = Tween<double>(begin: -100, end: 0).animate(
      CurvedAnimation(
        parent: _heroController,
        curve: const Interval(0.2, 0.8, curve: Curves.easeOutCubic),
      ),
    );
    _rotateAnimation = Tween<double>(begin: -0.5, end: 0).animate(
      CurvedAnimation(
        parent: _heroController,
        curve: const Interval(0.3, 1.0, curve: Curves.elasticOut),
      ),
    );
    _glowAnimation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _heroController.forward();
  }

  @override
  void dispose() {
    _heroController.dispose();
    _particleController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        _heroController,
        _particleController,
        _pulseController,
      ]),
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _slideAnimation.value),
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: Opacity(
              opacity: _fadeAnimation.value,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: RecordHeroParticles(
                      progress: _particleController.value,
                    ),
                  ),
                  RecordHeroCardBody(
                    milestone: widget.milestone,
                    rotateValue: _rotateAnimation.value,
                    glowValue: _glowAnimation.value,
                    shimmerStop: _particleController.value,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
