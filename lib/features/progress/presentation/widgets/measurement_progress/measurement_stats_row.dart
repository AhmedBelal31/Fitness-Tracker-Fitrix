import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'measurement_card_data.dart';
import 'measurement_stat_item.dart';

class MeasurementStatsRow extends StatelessWidget {
  final MeasurementCardData cardData;

  const MeasurementStatsRow({super.key, required this.cardData});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final goal = cardData.goal;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          MeasurementStatItem(
            label: s.current2,
            value: cardData.lastValue.toStringAsFixed(1),
            unit: cardData.unit,
          ),
          const _GradientStatDivider(),
          MeasurementStatItem(
            label: s.start,
            value: cardData.firstValue.toStringAsFixed(1),
            unit: cardData.unit,
          ),
          const _GradientStatDivider(),
          MeasurementStatItem(
            label: s.goal,
            value: goal != null ? goal.toStringAsFixed(1) : '-',
            unit: goal != null ? cardData.unit : '',
          ),
        ],
      ),
    );
  }
}

class _GradientStatDivider extends StatelessWidget {
  const _GradientStatDivider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 40.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white.withValues(alpha: 0.1),
            Colors.white.withValues(alpha: 0.3),
            Colors.white.withValues(alpha: 0.1),
          ],
        ),
      ),
    );
  }
}
