import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/exercise_model.dart';
import '../hero_exercise_image.dart';

class ExerciseHeroAppBar extends StatelessWidget {
  final ExerciseModel exercise;
  final VoidCallback onProgressPressed;

  const ExerciseHeroAppBar({
    super.key,
    required this.exercise,
    required this.onProgressPressed,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return SliverAppBar(
      expandedHeight: 300.h,
      pinned: true,
      backgroundColor: ColorsManager.getPrimaryGreen(context),
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: Container(
          width: 36.w,
          height: 36.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.4),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.arrow_back, color: Colors.white, size: 20.sp),
        ),
      ),
      actions: [
        IconButton(
          onPressed: onProgressPressed,
          icon: Container(
            width: 36.w,
            height: 36.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.4),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.show_chart, color: Colors.white, size: 20.sp),
          ),
          tooltip: s.view_progress,
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            HeroExerciseImage(
              heroTag: 'exercise_image_${exercise.id}',
              imageUrl: exercise.imageUrl,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.7),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
