import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../data/models/trainee_data.dart';

class TraineeDetailsAppBar extends StatelessWidget {
  final TraineeData trainee;
  final VoidCallback onChatPressed;

  const TraineeDetailsAppBar({
    super.key,
    required this.trainee,
    required this.onChatPressed,
  });

  String _initials() {
    final first = trainee.firstName.isNotEmpty ? trainee.firstName[0] : '';
    final last = trainee.lastName.isNotEmpty ? trainee.lastName[0] : '';
    final combined = '$first$last'.toUpperCase();
    return combined.isEmpty ? '?' : combined;
  }

  @override
  Widget build(BuildContext context) {
    final secondaryGreen = ColorsManager.getSecondaryGreen(context);
    final hasImage = trainee.image != null && trainee.image!.isNotEmpty;
    final displayName =
        trainee.fullName ?? '${trainee.firstName} ${trainee.lastName}';

    return SliverAppBar(
      expandedHeight: 200.h,
      pinned: true,
      backgroundColor: secondaryGreen.withValues(alpha: 0.6),
      actions: [
        IconButton(
          icon: const Icon(Icons.chat_bubble_outline, color: Colors.white),
          onPressed: onChatPressed,
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                secondaryGreen.withValues(alpha: 0.5),
                secondaryGreen.withValues(alpha: 0.7),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 40.r,
                  backgroundColor: Colors.white,
                  backgroundImage: hasImage
                      ? NetworkImage(trainee.image!)
                      : null,
                  child: hasImage
                      ? null
                      : Text(
                          _initials(),
                          style: TextStyle(
                            fontSize: 28.sp,
                            fontWeight: FontWeight.bold,
                            color: ColorsManager.getPrimaryGreen(context),
                          ),
                        ),
                ),
                SizedBox(height: 12.h),
                Text(
                  displayName,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  trainee.email,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
