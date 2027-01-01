import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/styles.dart';
import '../../../../generated/l10n.dart';
import '../../../home/data/mock_data.dart';
import '../../../host/presentation/widgets/recent_workout_card.dart';
import '../widgets/trainer_workouts/trainer_workouts_empty_state.dart';
import '../widgets/trainer_workouts/trainer_workouts_filter_chips.dart';
import '../widgets/trainer_workouts/trainer_workouts_filter_sheet.dart';
import '../widgets/trainer_workouts/trainer_workouts_stats_row.dart';

class TrainerWorkoutsScreen extends StatefulWidget {
  const TrainerWorkoutsScreen({super.key});

  @override
  State<TrainerWorkoutsScreen> createState() => _TrainerWorkoutsScreenState();
}

class _TrainerWorkoutsScreenState extends State<TrainerWorkoutsScreen> {
  String _selectedFilter = 'all';

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final workouts = MockData.getMockUserDashboard().recentWorkouts ?? [];

    return Scaffold(
      backgroundColor: ColorsManager.scaffoldBackground,
      appBar: AppBar(
        title: Text(s.workouts, style: TextStyles.headline2),
        backgroundColor: ColorsManager.scaffoldBackground,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.filter_list,
              color: ColorsManager.primaryGreen,
            ),
            onPressed: () => showTrainerWorkoutsFilterSheet(context),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await Future.delayed(const Duration(seconds: 1));
        },
        color: ColorsManager.primaryGreen,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TrainerWorkoutsStatsRow(),
              SizedBox(height: 24.h),
              TrainerWorkoutsFilterChips(
                selectedFilter: _selectedFilter,
                onSelected: (value) => setState(() => _selectedFilter = value),
              ),
              SizedBox(height: 24.h),
              Text(s.recent_workouts, style: TextStyles.subtitle1),
              SizedBox(height: 16.h),
              if (workouts.isNotEmpty)
                ...workouts.asMap().entries.map(
                  (entry) => Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: RecentWorkoutCard(
                      workout: entry.value,
                      index: entry.key,
                    ),
                  ),
                )
              else
                const TrainerWorkoutsEmptyState(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'create_workout_trainer_fab',
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(s.create_workout),
              backgroundColor: ColorsManager.success,
            ),
          );
        },
        backgroundColor: ColorsManager.primaryGreen,
        foregroundColor: ColorsManager.whiteText,
        icon: const Icon(Icons.add),
        label: Text(s.create_workout, style: TextStyles.buttonMedium),
      ),
    );
  }
}
