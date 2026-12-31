import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/theming/app_colors.dart';
import '../../../../../../generated/l10n.dart';
import '../../../data/models/trainee_request_model.dart';

class TraineeActionButton extends StatelessWidget {
  final Trainee trainee;
  final VoidCallback onSendInvitation;

  const TraineeActionButton({
    super.key,
    required this.trainee,
    required this.onSendInvitation,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final secondaryText = ColorsManager.getSecondaryText(context);

    if (trainee.isInRelation) {
      return ElevatedButton(
        onPressed: null,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryGreen.withValues(alpha: 0.1),
          foregroundColor: primaryGreen,
          disabledBackgroundColor: primaryGreen.withValues(alpha: 0.1),
          disabledForegroundColor: primaryGreen,
          padding: EdgeInsets.symmetric(vertical: 14.h),
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
            side: BorderSide(
              color: primaryGreen.withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_rounded, size: 18.sp, color: primaryGreen),
            SizedBox(width: 8.w),
            Text(
              s.connected,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
                color: primaryGreen,
              ),
            ),
          ],
        ),
      );
    }

    if (trainee.hasRequestPending) {
      return ElevatedButton(
        onPressed: null,
        style: ElevatedButton.styleFrom(
          backgroundColor: secondaryText.withValues(alpha: 0.15),
          disabledBackgroundColor: secondaryText.withValues(alpha: 0.15),
          disabledForegroundColor: secondaryText,
          padding: EdgeInsets.symmetric(vertical: 14.h),
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.schedule_rounded, size: 18.sp),
            SizedBox(width: 8.w),
            Text(
              s.pending,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            ColorsManager.darkGreen,
            ColorsManager.secondaryGreen,
            ColorsManager.darkGreen,
          ],
          stops: const [0.0, 0.5, 1.0],
        ),
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(
            color: ColorsManager.darkGreen.withValues(alpha: 0.4),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onSendInvitation,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: ColorsManager.whiteText,
          padding: EdgeInsets.symmetric(vertical: 14.h),
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person_add_rounded, size: 18.sp),
            SizedBox(width: 8.w),
            Text(
              s.send_invitation,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
