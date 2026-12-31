import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/theming/app_colors.dart';
import '../../../../../../generated/l10n.dart';
import '../../../data/trainer.dart';

class TrainerInfoSection extends StatelessWidget {
  final Trainer trainer;

  const TrainerInfoSection({super.key, required this.trainer});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                trainer.name,
                style: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.bold,
                  color: ColorsManager.getPrimaryText(context),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (trainer.hasRequestPending)
              Container(
                margin: EdgeInsets.only(left: 8.w),
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      ColorsManager.warning.withValues(alpha: 0.2),
                      ColorsManager.warning.withValues(alpha: 0.15),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(
                    color: ColorsManager.warning.withValues(alpha: 0.4),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.schedule_rounded,
                      size: 12.sp,
                      color: ColorsManager.warning,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      s.pending,
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.bold,
                        color: ColorsManager.warning,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        SizedBox(height: 10.h),
        if (trainer.email != null) ...[
          _TrainerContactRow(icon: Icons.email_outlined, text: trainer.email!),
          SizedBox(height: 6.h),
        ],
        if (trainer.phoneNumber != null)
          _TrainerContactRow(
            icon: Icons.phone_outlined,
            text: trainer.phoneNumber!,
          ),
      ],
    );
  }
}

class _TrainerContactRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _TrainerContactRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: primaryGreen.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Icon(icon, size: 14.sp, color: primaryGreen),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 12.sp,
              color: ColorsManager.getSecondaryText(context),
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
