import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../data/achievements_models.dart';
import 'milestone_card.dart';

class AnimatedMilestonesList extends StatefulWidget {
  final List<MilestoneModel> milestones;

  const AnimatedMilestonesList({super.key, required this.milestones});

  @override
  State<AnimatedMilestonesList> createState() => _AnimatedMilestonesListState();
}

class _AnimatedMilestonesListState extends State<AnimatedMilestonesList>
    with TickerProviderStateMixin {
  late final List<AnimationController> _controllers;
  late final List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    final count = widget.milestones.length;
    _controllers = List.generate(
      count,
      (_) => AnimationController(
        duration: const Duration(milliseconds: 500),
        vsync: this,
      ),
    );
    _animations = _controllers
        .map(
          (controller) =>
              CurvedAnimation(parent: controller, curve: Curves.easeOutCubic),
        )
        .toList();

    for (var i = 0; i < count; i++) {
      Future.delayed(Duration(milliseconds: i * 200), () {
        if (mounted) _controllers[i].forward();
      });
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: widget.milestones.asMap().entries.map((entry) {
        final index = entry.key;
        final milestone = entry.value;

        return AnimatedBuilder(
          animation: _animations[index],
          builder: (context, child) {
            final value = _animations[index].value;
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(30 * (1 - value), 0),
                child: Transform.scale(
                  scale: 0.95 + (0.05 * value),
                  child: child,
                ),
              ),
            );
          },
          child: Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: MilestoneCard(milestone: milestone, index: index),
          ),
        );
      }).toList(),
    );
  }
}
