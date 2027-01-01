import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';

class UserWorkoutsEmptyState extends StatelessWidget {
  final bool isSearching;

  const UserWorkoutsEmptyState({super.key, required this.isSearching});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.all(40.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSearching ? Icons.search_off : Icons.fitness_center_outlined,
              size: 80.sp,
              color: ColorsManager.getSecondaryText(context),
            ),
            SizedBox(height: 24.h),
            Text(
              isSearching ? s.no_workouts_found : s.no_workouts_yet,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: ColorsManager.getPrimaryText(context),
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              isSearching ? s.try_different_date : s.start_your_fitness_journey,
              style: TextStyle(
                fontSize: 14,
                color: ColorsManager.getSecondaryText(context),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class UserWorkoutsSectionHeader extends StatelessWidget {
  final bool isSearching;
  final int count;

  const UserWorkoutsSectionHeader({
    super.key,
    required this.isSearching,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          isSearching ? s.search_results : s.workout_history,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: ColorsManager.getPrimaryText(context),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: primaryGreen.withValues(alpha: isDark ? 0.15 : 0.1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Text(
            '$count ${s.sessions}',
            style: TextStyle(
              fontSize: 12,
              color: primaryGreen,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
