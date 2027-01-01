import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/goal_model.dart';
import 'animated_goals/animated_goal_item.dart';

class AnimatedGoalsCard extends StatefulWidget {
  final List<GoalData> goals;

  const AnimatedGoalsCard({super.key, required this.goals});

  @override
  State<AnimatedGoalsCard> createState() => _AnimatedGoalsCardState();
}

class _AnimatedGoalsCardState extends State<AnimatedGoalsCard>
    with TickerProviderStateMixin {
  late final List<AnimationController> _controllers;
  late final List<Animation<double>> _progressAnimations;

  static const _goalColors = [
    ColorsManager.primaryGreen,
    ColorsManager.info,
    ColorsManager.warning,
  ];

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      widget.goals.length,
      (index) => AnimationController(
        duration: Duration(milliseconds: 1500 + (index * 200)),
        vsync: this,
      ),
    );
    _progressAnimations = _controllers
        .map(
          (controller) => Tween<double>(begin: 0.0, end: 1.0).animate(
            CurvedAnimation(parent: controller, curve: Curves.easeOutCubic),
          ),
        )
        .toList();

    for (var i = 0; i < _controllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 100), () {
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
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: ColorsManager.cardBackground,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: ColorsManager.cardShadow,
      ),
      child: Column(
        children: List.generate(widget.goals.length, (index) {
          final isLast = index == widget.goals.length - 1;
          return Column(
            children: [
              AnimatedGoalItem(
                goal: widget.goals[index],
                progressAnimation: _progressAnimations[index],
                color: _goalColors[index % _goalColors.length],
              ),
              if (!isLast) SizedBox(height: 16.h),
            ],
          );
        }),
      ),
    );
  }
}
