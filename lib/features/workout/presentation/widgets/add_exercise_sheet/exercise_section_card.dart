import 'package:fitrix/core/di/get_it.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/features/exercises/presentation/cubit/exercises_cubit.dart';
import 'package:fitrix/features/exercises/presentation/screens/section_exercises_screen.dart';
import 'package:fitrix/features/workout/presentation/cubit/workouts_cubit.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'exercise_section_meta.dart';

class ExerciseSectionCard extends StatelessWidget {
  final dynamic section;
  final String workoutId;
  final VoidCallback onExerciseAdded;
  final int index;

  const ExerciseSectionCard({
    super.key,
    required this.section,
    required this.workoutId,
    required this.onExerciseAdded,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 400 + (index * 100)),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Transform.scale(scale: value, child: child);
      },
      child: InkWell(
        onTap: () {
          final workoutsCubit = context.read<WorkoutsCubit>();
          final navigator = Navigator.of(context);
          navigator.pop();
          navigator
              .push(
                MaterialPageRoute(
                  builder: (_) => MultiBlocProvider(
                    providers: [
                      BlocProvider(create: (_) => di.get<ExercisesCubit>()),
                      BlocProvider.value(value: workoutsCubit),
                    ],
                    child: SectionExercisesScreen(
                      sectionId: section.id,
                      sectionName: section.name,
                      workoutId: workoutId,
                    ),
                  ),
                ),
              )
              .then((_) => onExerciseAdded());
        },
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: primaryGreen.withValues(alpha: isDark ? 0.3 : 0.2),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: primaryGreen.withValues(alpha: isDark ? 0.15 : 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  getSectionIcon(section.name),
                  size: 32.sp,
                  color: primaryGreen,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                getLocalizedSectionName(s, section.name),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: ColorsManager.getPrimaryText(context),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
