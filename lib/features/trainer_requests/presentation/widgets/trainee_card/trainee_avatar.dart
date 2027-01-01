import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/theming/app_colors.dart';
import '../../../data/models/trainee_request_model.dart';

class TraineeAvatar extends StatelessWidget {
  final Trainee trainee;

  const TraineeAvatar({super.key, required this.trainee});

  @override
  Widget build(BuildContext context) {
    final badgeColor = trainee.gender == 1
        ? ColorsManager.blue
        : Colors.pink.shade400;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: primaryGreen.withValues(alpha: 0.3),
              width: 2.5,
            ),
            boxShadow: [
              BoxShadow(
                color: primaryGreen.withValues(alpha: 0.2),
                blurRadius: 8,
                spreadRadius: 1,
              ),
            ],
          ),
          child: CircleAvatar(
            radius: 36.r,
            backgroundColor: primaryGreen.withValues(alpha: 0.1),
            backgroundImage: trainee.image != null
                ? NetworkImage(trainee.image!)
                : null,
            child: trainee.image == null
                ? Icon(Icons.person_rounded, color: primaryGreen, size: 32.sp)
                : null,
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: Container(
            padding: EdgeInsets.all(6.w),
            decoration: BoxDecoration(
              color: badgeColor,
              shape: BoxShape.circle,
              border: Border.all(
                color: ColorsManager.getCardBackground(context),
                width: 2.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: badgeColor.withValues(alpha: 0.3),
                  blurRadius: 6,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Icon(
              trainee.genderIcon,
              size: 14.sp,
              color: ColorsManager.whiteText,
            ),
          ),
        ),
      ],
    );
  }
}
