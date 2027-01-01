import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainerProfileHeader extends StatelessWidget {
  const TrainerProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: ColorsManager.primaryGradient,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: ColorsManager.primaryShadow,
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 100.w,
                height: 100.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: ColorsManager.whiteText, width: 4),
                  color: ColorsManager.whiteText,
                ),
                child: Center(
                  child: Text(
                    'CA',
                    style: TextStyles.headline1.copyWith(
                      color: ColorsManager.primaryGreen,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: const BoxDecoration(
                    color: ColorsManager.whiteText,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.camera_alt,
                    size: 20.sp,
                    color: ColorsManager.primaryGreen,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Text('Coach Ahmed', style: TextStyles.font24WhiteBold),
          SizedBox(height: 4.h),
          Text('coach.ahmed@fitrix.com', style: TextStyles.font14WhiteMedium),
          SizedBox(height: 8.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: ColorsManager.whiteText.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              'Professional Trainer',
              style: TextStyles.font12WhiteRegular,
            ),
          ),
          SizedBox(height: 16.h),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorsManager.whiteText,
              foregroundColor: ColorsManager.primaryGreen,
            ),
            child: Text(s.edit_your_profile),
          ),
        ],
      ),
    );
  }
}
