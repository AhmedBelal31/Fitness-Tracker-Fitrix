import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/features/trainer/data/models/trainee_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TraineeCardAvatar extends StatelessWidget {
  final TraineeData trainee;

  const TraineeCardAvatar({super.key, required this.trainee});

  @override
  Widget build(BuildContext context) {
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final imageUrl = trainee.image;
    final first = trainee.firstName.isNotEmpty ? trainee.firstName[0] : '';
    final last = trainee.lastName.isNotEmpty ? trainee.lastName[0] : '';
    final initials = '$first$last'.toUpperCase();

    return CircleAvatar(
      radius: 30.r,
      backgroundColor: primaryGreen.withValues(alpha: 0.2),
      backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
      child: imageUrl == null
          ? Text(
              initials.isNotEmpty ? initials : '?',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
                color: primaryGreen,
              ),
            )
          : null,
    );
  }
}
