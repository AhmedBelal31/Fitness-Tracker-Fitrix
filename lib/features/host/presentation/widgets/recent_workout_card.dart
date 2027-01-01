import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../home/data/dashboard_model.dart';
import 'recent_workout/recent_workout_exercises_wrap.dart';
import 'recent_workout/recent_workout_header.dart';
import 'recent_workout/recent_workout_stats_row.dart';

class RecentWorkoutCard extends StatefulWidget {
  final RecentWorkoutModel workout;
  final VoidCallback? onTap;
  final int index;

  const RecentWorkoutCard({
    required this.workout,
    this.onTap,
    this.index = 0,
    super.key,
  });

  @override
  State<RecentWorkoutCard> createState() => _RecentWorkoutCardState();
}

class _RecentWorkoutCardState extends State<RecentWorkoutCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _floatingAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    final baseDuration = 2500 + (widget.index * 400);
    _controller = AnimationController(
      duration: Duration(milliseconds: baseDuration),
      vsync: this,
    );
    _floatingAnimation = Tween<double>(
      begin: -10.0,
      end: 10.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _scaleAnimation = Tween<double>(
      begin: 0.98,
      end: 1.02,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Future.delayed(Duration(milliseconds: widget.index * 150), () {
        if (mounted) {
          _controller.repeat(reverse: true);
        }
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cardContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RecentWorkoutHeader(
          date: widget.workout.date,
          isCompleted: widget.workout.isCompleted,
        ),
        SizedBox(height: 12.h),
        Divider(color: ColorsManager.lightBorder, height: 1),
        SizedBox(height: 12.h),
        RecentWorkoutStatsRow(
          exerciseCount: widget.workout.exercises.length,
          totalSets: widget.workout.totalSets,
          durationMinutes: widget.workout.duration,
        ),
        if (widget.workout.exercises.isNotEmpty) ...[
          SizedBox(height: 12.h),
          RecentWorkoutExercisesWrap(exercises: widget.workout.exercises),
        ],
      ],
    );

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatingAnimation.value),
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: InkWell(
              onTap: widget.onTap ?? () {},
              borderRadius: BorderRadius.circular(16.r),
              child: Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: ColorsManager.cardBackground,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 15,
                      spreadRadius: 1,
                      offset: Offset(0, 4 + _floatingAnimation.value / 3),
                    ),
                    BoxShadow(
                      color: ColorsManager.primaryGreen.withValues(alpha: 0.1),
                      blurRadius: 8,
                      spreadRadius: 0,
                      offset: Offset(0, 2 + _floatingAnimation.value / 4),
                    ),
                  ],
                ),
                child: child,
              ),
            ),
          ),
        );
      },
      child: cardContent,
    );
  }
}
