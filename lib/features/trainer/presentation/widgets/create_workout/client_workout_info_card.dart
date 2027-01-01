import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/trainee_data.dart';

class ClientWorkoutInfoCard extends StatelessWidget {
  final TraineeData trainee;

  const ClientWorkoutInfoCard({super.key, required this.trainee});

  String _initials() {
    final first = trainee.firstName.isNotEmpty ? trainee.firstName[0] : '';
    final last = trainee.lastName.isNotEmpty ? trainee.lastName[0] : '';
    final combined = '$first$last'.toUpperCase();
    return combined.isEmpty ? '?' : combined;
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final hasImage = trainee.image != null && trainee.image!.isNotEmpty;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Transform.scale(
        scale: 0.9 + (value * 0.1),
        child: Opacity(opacity: value, child: child),
      ),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: primaryGreen.withValues(alpha: isDark ? 0.15 : 0.1),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: primaryGreen.withValues(alpha: isDark ? 0.4 : 0.3),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28.r,
              backgroundColor: primaryGreen.withValues(alpha: 0.2),
              backgroundImage: hasImage ? NetworkImage(trainee.image!) : null,
              child: hasImage
                  ? null
                  : Text(
                      _initials(),
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: primaryGreen,
                      ),
                    ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.creating_workout_for,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: ColorsManager.getSecondaryText(context),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    trainee.fullName ??
                        '${trainee.firstName} ${trainee.lastName}',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: ColorsManager.getPrimaryText(context),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: primaryGreen,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.fitness_center,
                color: isDark ? ColorsManager.darkScaffold : Colors.white,
                size: 20.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
