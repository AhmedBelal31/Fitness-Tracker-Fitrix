import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../user_widgets/quick_actions_card.dart';
import '../user_widgets/user_home_custom_exercises.dart';
import '../user_widgets/user_home_records.dart';
import '../user_widgets/user_home_sections.dart';

class MyTrainingTab extends StatelessWidget {
  const MyTrainingTab({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: const QuickActionsCard(),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 20.h),
            child: const UserHomeRecords(),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: const UserHomeSections(),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: const UserHomeCustomExercises(),
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 50.h)),
      ],
    );
  }
}
