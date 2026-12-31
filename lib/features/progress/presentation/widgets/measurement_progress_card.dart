import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/progress_models.dart';
import 'measurement_progress/measurement_card_data.dart';
import 'measurement_progress/measurement_card_header.dart';
import 'measurement_progress/measurement_stats_row.dart';

class MeasurementProgressCard extends StatelessWidget {
  final MeasurementCardsResponse cards;
  final MeasurementCardType type;

  const MeasurementProgressCard({
    super.key,
    required this.cards,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    final cardData = MeasurementCardData.fromType(
      cards: cards,
      type: type,
      s: S.of(context),
    );

    return Container(
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        gradient: cardData.gradient,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: cardData.gradient.colors.first.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MeasurementCardHeader(cardData: cardData),
          SizedBox(height: 16.h),
          MeasurementStatsRow(cardData: cardData),
        ],
      ),
    );
  }
}
