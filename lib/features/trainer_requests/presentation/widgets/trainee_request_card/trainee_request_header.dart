import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../data/models/trainee_request_model.dart';

class TraineeRequestHeader extends StatelessWidget {
  final TraineeRequest request;

  const TraineeRequestHeader({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final secondaryText = ColorsManager.getSecondaryText(context);

    return Row(
      children: [
        Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: primaryGreen.withValues(alpha: 0.3),
                  width: 2.5,
                ),
              ),
              child: CircleAvatar(
                radius: 32.r,
                backgroundColor: primaryGreen.withValues(alpha: 0.1),
                backgroundImage: request.traineeImage != null
                    ? NetworkImage(request.traineeImage!)
                    : null,
                child: request.traineeImage == null
                    ? Icon(
                        Icons.person_rounded,
                        color: primaryGreen,
                        size: 32.sp,
                      )
                    : null,
              ),
            ),
            Positioned(
              bottom: 2,
              right: 2,
              child: Container(
                width: 14.w,
                height: 14.h,
                decoration: BoxDecoration(
                  color: ColorsManager.success,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: ColorsManager.getCardBackground(context),
                    width: 2.5,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                request.traineeName,
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.bold,
                  color: ColorsManager.getPrimaryText(context),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 6.h),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    size: 13.sp,
                    color: secondaryText,
                  ),
                  SizedBox(width: 6.w),
                  Expanded(
                    child: Text(
                      s.requested_on(
                        DateFormat('MMM dd, yyyy').format(request.createdAt),
                      ),
                      style: TextStyle(fontSize: 12.sp, color: secondaryText),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          ColorsManager.warningYellow.withValues(alpha: 0.2),
                          ColorsManager.warningYellow.withValues(alpha: 0.15),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(6.r),
                      border: Border.all(
                        color: ColorsManager.warningYellow.withValues(
                          alpha: 0.4,
                        ),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.schedule_rounded,
                          size: 10.sp,
                          color: ColorsManager.warningYellow,
                        ),
                        SizedBox(width: 3.w),
                        Text(
                          s.pending,
                          style: TextStyle(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w600,
                            color: ColorsManager.warningYellow,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
