import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../home/data/mock_data.dart';
import '../../../host/presentation/widgets/trainee_card.dart';
import '../widgets/trainer_trainees/trainees_bottom_sheets.dart';
import '../widgets/trainer_trainees/trainees_empty_state.dart';
import '../widgets/trainer_trainees/trainees_stats_summary.dart';

class TrainerTraineesScreen extends StatefulWidget {
  const TrainerTraineesScreen({super.key});

  @override
  State<TrainerTraineesScreen> createState() => _TrainerTraineesScreenState();
}

class _TrainerTraineesScreenState extends State<TrainerTraineesScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final trainees = MockData.getMockTrainees();
    final filteredTrainees = trainees
        .where(
          (trainee) => trainee.fullName.toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ),
        )
        .toList();

    return Scaffold(
      backgroundColor: ColorsManager.scaffoldBackground,
      appBar: AppBar(
        title: Text(s.trainees, style: TextStyles.headline2),
        backgroundColor: ColorsManager.scaffoldBackground,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: ColorsManager.primaryGreen),
            onPressed: () => showTraineesSearchSheet(
              context,
              (value) => setState(() => _searchQuery = value),
            ),
          ),
          IconButton(
            icon: const Icon(
              Icons.filter_list,
              color: ColorsManager.primaryGreen,
            ),
            onPressed: () => showTraineesFilterSheet(context),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => Future.delayed(const Duration(seconds: 1)),
        color: ColorsManager.primaryGreen,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TraineesStatsSummary(totalCount: trainees.length),
              SizedBox(height: 24.h),
              Text(
                '${filteredTrainees.length} ${s.trainees}',
                style: TextStyles.subtitle1,
              ),
              SizedBox(height: 16.h),
              if (filteredTrainees.isNotEmpty)
                ...filteredTrainees.asMap().entries.map(
                  (entry) => Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: TraineeCard(
                      trainee: entry.value,
                      index: entry.key,
                      onTap: () =>
                          showTraineeQuickDetailsSheet(context, entry.value),
                    ),
                  ),
                )
              else
                const TraineesEmptyState(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'add_trainee_list_fab',
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(s.add_trainee),
              backgroundColor: ColorsManager.success,
            ),
          );
        },
        backgroundColor: ColorsManager.primaryGreen,
        foregroundColor: ColorsManager.whiteText,
        icon: const Icon(Icons.person_add),
        label: Text(s.add_trainee, style: TextStyles.buttonMedium),
      ),
    );
  }
}
