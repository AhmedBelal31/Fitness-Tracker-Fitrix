import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/progress_models.dart';
import 'goals_list/goals_list_item.dart';

class GoalsListCard extends StatefulWidget {
  final MeasurementCardsResponse cards;
  final S s;

  const GoalsListCard({super.key, required this.cards, required this.s});

  @override
  State<GoalsListCard> createState() => _GoalsListCardState();
}

class _GoalsListCardState extends State<GoalsListCard>
    with TickerProviderStateMixin {
  late final List<AnimationController> _controllers;
  late final List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      3,
      (_) => AnimationController(
        duration: const Duration(milliseconds: 1500),
        vsync: this,
      ),
    );
    _animations = _controllers
        .map(
          (controller) => Tween<double>(begin: 0.0, end: 1.0).animate(
            CurvedAnimation(parent: controller, curve: Curves.easeOutCubic),
          ),
        )
        .toList();

    for (var i = 0; i < _controllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 150), () {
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

  double _progressRatio(double current, double? goal) {
    if (goal == null || goal == 0) return 0.0;
    return (current / goal) * 100;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          GoalsListItem(
            title: widget.s.weight_goal,
            progress: _progressRatio(
              widget.cards.weightCard.lastWeight,
              widget.cards.weightCard.weightGoal,
            ),
            color: isDark
                ? const Color(0xFF66BB6A)
                : ColorsManager.primaryGreen,
            animation: _animations[0],
          ),
          SizedBox(height: 16.h),
          GoalsListItem(
            title: widget.s.body_fat_goal,
            progress: _progressRatio(
              widget.cards.bodyFatCard.lastBodyFat,
              widget.cards.bodyFatCard.bodyFatGoal,
            ),
            color: isDark ? const Color(0xFF42A5F5) : ColorsManager.info,
            animation: _animations[1],
          ),
          SizedBox(height: 16.h),
          GoalsListItem(
            title: widget.s.muscle_mass_goal,
            progress: _progressRatio(
              widget.cards.muscleMassCard.lastMuscleMass,
              widget.cards.muscleMassCard.muscleMassGoal,
            ),
            color: isDark ? const Color(0xFFFFB74D) : ColorsManager.warning,
            animation: _animations[2],
          ),
        ],
      ),
    );
  }
}
