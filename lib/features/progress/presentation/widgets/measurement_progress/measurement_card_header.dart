import 'package:fitrix/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'measurement_card_data.dart';

class MeasurementCardHeader extends StatelessWidget {
  final MeasurementCardData cardData;

  const MeasurementCardHeader({super.key, required this.cardData});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(cardData.icon, color: Colors.white, size: 14.sp),
              ),
              SizedBox(width: 4.w),
              Flexible(
                child: Text(
                  cardData.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles.font16WhiteSemiBold.copyWith(
                    shadows: [
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        offset: const Offset(0, 1),
                        blurRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 8.w),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                cardData.isGoodChange ? Icons.trending_down : Icons.trending_up,
                size: 14.sp,
                color: Colors.white,
              ),
              SizedBox(width: 4.w),
              Text(
                '${cardData.change.abs().toStringAsFixed(1)} ${cardData.unit}',
                style: TextStyles.font12WhiteSemiBold.copyWith(
                  shadows: [
                    Shadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      offset: const Offset(0, 1),
                      blurRadius: 2,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
