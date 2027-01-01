import 'package:fitrix/features/trainer/presentation/widgets/active_trainees_section.dart';
import 'package:fitrix/features/trainer/presentation/widgets/pending_requests_section.dart';
import 'package:fitrix/features/trainer/presentation/widgets/trainer_stats_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainerModeTab extends StatelessWidget {
  const TrainerModeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: const TrainerStatsCard(),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: const PendingRequestsSection(),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: const ActiveTraineesSection(),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 50.h)),
      ],
    );
  }
}
