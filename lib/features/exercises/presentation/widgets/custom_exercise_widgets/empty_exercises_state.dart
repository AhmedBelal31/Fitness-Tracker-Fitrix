import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/styles.dart';
import '../../../../../generated/l10n.dart';

class EmptyExercisesState extends StatelessWidget {
  final VoidCallback onCreateTap;
  final bool hasFilters;
  final VoidCallback? onClearFilters;

  const EmptyExercisesState({
    super.key,
    required this.onCreateTap,
    this.hasFilters = false,
    this.onClearFilters,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 800),
      tween: Tween<double>(begin: 0, end: 1),
      curve: Curves.easeOutCubic,
      builder: (context, double value, child) {
        return Opacity(
          opacity: value.clamp(0.0, 1.0),
          child: Transform.scale(scale: 0.8 + (0.2 * value), child: child),
        );
      },
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(40.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _EmptyExercisesIcon(hasFilters: hasFilters),
              SizedBox(height: 24.h),
              Text(
                hasFilters ? s.no_exercises_found : s.no_custom_exercises_yet,
                style: TextStyles.headline3,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12.h),
              Text(
                hasFilters
                    ? s.try_different_filters
                    : s.create_your_own_exercises,
                style: TextStyles.bodyMedium.copyWith(
                  color: ColorsManager.secondaryText,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 32.h),
              _EmptyExercisesActionButton(
                label: hasFilters
                    ? s.clear_filters
                    : s.create_your_first_exercise,
                icon: hasFilters ? Icons.clear : Icons.add,
                onPressed: hasFilters ? onClearFilters : onCreateTap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyExercisesIcon extends StatelessWidget {
  final bool hasFilters;

  const _EmptyExercisesIcon({required this.hasFilters});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 1000),
      tween: Tween<double>(begin: 0, end: 1),
      curve: Curves.easeOutBack,
      builder: (context, double value, child) {
        return Transform.rotate(
          angle: (1 - value) * 0.5,
          child: Transform.scale(scale: value.clamp(0.0, 1.0), child: child),
        );
      },
      child: Container(
        width: 120.w,
        height: 120.h,
        decoration: BoxDecoration(
          color: ColorsManager.primaryGreen.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          hasFilters ? Icons.search_off : Icons.fitness_center_outlined,
          size: 60.sp,
          color: ColorsManager.primaryGreen,
        ),
      ),
    );
  }
}

class _EmptyExercisesActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  const _EmptyExercisesActionButton({
    required this.label,
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      duration: const Duration(milliseconds: 600),
      tween: Tween<double>(begin: 0, end: 1),
      curve: Curves.easeOutBack,
      builder: (context, double value, child) {
        return Transform.scale(scale: value.clamp(0.8, 1.0), child: child);
      },
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 20),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorsManager.primaryGreen,
          foregroundColor: ColorsManager.whiteText,
          padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          elevation: 4,
        ),
      ),
    );
  }
}
