import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theming/app_colors.dart';
import '../../domain/entities/workout_session_entity.dart';
import 'workout_header/workout_header_back_button.dart';
import 'workout_header/workout_header_collapsed_title.dart';
import 'workout_header/workout_header_expanded_content.dart';
import 'workout_header/workout_header_painter.dart';

export 'workout_header/workout_header_painter.dart';
export 'workout_header/workout_header_section_wrapper.dart';

class WorkoutHeaderSection extends SliverPersistentHeaderDelegate {
  final WorkoutSessionEntity workout;
  final Animation<double> animation;

  WorkoutHeaderSection({required this.workout, required this.animation});

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final progress = shrinkOffset / maxExtent;
    final isCollapsed = progress > 0.5;

    return Stack(
      fit: StackFit.expand,
      children: [
        if (isCollapsed)
          Container(color: ColorsManager.getSecondaryGreen(context))
        else
          AnimatedBuilder(
            animation: animation,
            builder: (_, _) => CustomPaint(
              painter: WorkoutHeaderPainter(
                progress: animation.value,
                shrinkProgress: progress,
                isDark: isDark,
                isCompleted: workout.isCompleted,
              ),
            ),
          ),
        ClipRect(
          child: Stack(
            children: [
              if (!isCollapsed)
                WorkoutHeaderExpandedContent(
                  workout: workout,
                  animation: animation,
                  progress: progress,
                ),
              if (isCollapsed) WorkoutHeaderCollapsedTitle(progress: progress),
            ],
          ),
        ),
        const WorkoutHeaderBackButton(),
      ],
    );
  }

  @override
  double get maxExtent => 280.h;

  @override
  double get minExtent => 120.h;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      true;
}
