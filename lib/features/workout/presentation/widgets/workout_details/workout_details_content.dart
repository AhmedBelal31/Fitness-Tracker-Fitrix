import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../domain/entities/workout_session_entity.dart';
import '../workout_actions_section.dart';
import '../workout_exercises_list.dart';
import '../workout_header_section.dart';
import '../workout_notes_section.dart';
import '../workout_stats_section.dart';
import '../workout_timer_manager.dart';
import 'animated_progress_painter.dart';

class WorkoutDetailsContent extends StatelessWidget {
  final WorkoutSessionEntity workout;
  final String workoutId;
  final WorkoutTimerManager timerManager;
  final Animation<double> headerAnimation;
  final bool isUpdating;

  const WorkoutDetailsContent({
    super.key,
    required this.workout,
    required this.workoutId,
    required this.timerManager,
    required this.headerAnimation,
    required this.isUpdating,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomScrollView(
          slivers: [
            SliverPersistentHeader(
              pinned: true,
              delegate: WorkoutHeaderSection(
                workout: workout,
                animation: headerAnimation,
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    WorkoutStatsSection(workout: workout),
                    SizedBox(height: 24.h),
                    WorkoutActionsSection(
                      workout: workout,
                      workoutId: workoutId,
                      timerManager: timerManager,
                    ),
                    SizedBox(height: 24.h),
                    if (workout.notes != null && workout.notes!.isNotEmpty) ...[
                      WorkoutNotesSection(notes: workout.notes!),
                      SizedBox(height: 24.h),
                    ],
                    WorkoutExercisesList(
                      workout: workout,
                      workoutId: workoutId,
                    ),
                    SizedBox(height: 80.h),
                  ],
                ),
              ),
            ),
          ],
        ),
        if (isUpdating)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 800),
              builder: (context, value, _) => CustomPaint(
                size: Size(double.infinity, 3.h),
                painter: AnimatedProgressPainter(
                  progress: value,
                  color: ColorsManager.getPrimaryGreen(context),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
