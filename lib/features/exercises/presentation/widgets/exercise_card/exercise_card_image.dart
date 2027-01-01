import 'package:cached_network_image/cached_network_image.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/features/exercises/data/models/exercise_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExerciseCardImage extends StatelessWidget {
  final ExerciseModel exercise;
  final bool isDark;

  const ExerciseCardImage({
    super.key,
    required this.exercise,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final accentColor = exercise.isCustomExercise
        ? ColorsManager.getPrimaryGreen(context)
        : ColorsManager.info;
    final url = exercise.imageUrl;
    final fallbackIcon = Icon(
      Icons.fitness_center,
      color: accentColor,
      size: 30.sp,
    );

    return Hero(
      tag: 'exercise_image_${exercise.id}',
      child: Material(
        type: MaterialType.transparency,
        child: Container(
          width: 60.w,
          height: 60.w,
          decoration: BoxDecoration(
            color: accentColor.withValues(alpha: isDark ? 0.2 : 0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: url != null && url.isNotEmpty
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: CachedNetworkImage(
                    imageUrl: url,
                    fit: BoxFit.cover,
                    memCacheWidth: 180,
                    memCacheHeight: 180,
                    fadeInDuration: const Duration(milliseconds: 150),
                    placeholder: (context, _) => Center(
                      child: CircularProgressIndicator(
                        color: ColorsManager.getPrimaryGreen(context),
                        strokeWidth: 2,
                      ),
                    ),
                    errorWidget: (context, _, _) => fallbackIcon,
                  ),
                )
              : fallbackIcon,
        ),
      ),
    );
  }
}
