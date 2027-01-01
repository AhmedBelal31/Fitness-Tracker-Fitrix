import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitrix/core/di/get_it.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import '../cubit/achievements_cubit.dart';
import '../cubit/achievements_state.dart';
import '../widgets/records/animated_milestones_list.dart';
import '../widgets/records/records_empty_state.dart';
import '../widgets/records/records_error_state.dart';
import '../widgets/records/records_loading_state.dart';
import '../widgets/records/records_stats_summary.dart';

class AllRecordsScreen extends StatelessWidget {
  final AchievementsCubit? cubit;

  const AllRecordsScreen({super.key, this.cubit});

  @override
  Widget build(BuildContext context) {
    final providedCubit = cubit;
    if (providedCubit != null) {
      return BlocProvider.value(
        value: providedCubit,
        child: const _AllRecordsView(),
      );
    }
    return BlocProvider(
      create: (_) => di<AchievementsCubit>()..loadAchievements(),
      child: const _AllRecordsView(),
    );
  }
}

class _AllRecordsView extends StatelessWidget {
  const _AllRecordsView();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          s.all_records,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: ColorsManager.getPrimaryText(context),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 20.sp,
            color: ColorsManager.getPrimaryText(context),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocBuilder<AchievementsCubit, AchievementsState>(
        builder: (context, state) {
          if (state is AchievementsLoading) {
            return const RecordsLoadingState();
          }

          if (state is AchievementsError) {
            return RecordsErrorState(
              message: state.message,
              onRetry: () =>
                  context.read<AchievementsCubit>().loadAchievements(),
            );
          }

          if (state is AchievementsLoaded || state is AchievementsRefreshing) {
            final achievements = state is AchievementsLoaded
                ? state.achievements
                : (state as AchievementsRefreshing).currentAchievements;

            if (achievements.milestones.isEmpty) {
              return RecordsEmptyState(message: s.no_personal_records_yet);
            }

            return RefreshIndicator(
              color: ColorsManager.getPrimaryGreen(context),
              onRefresh: () =>
                  context.read<AchievementsCubit>().refreshAchievements(),
              child: ListView(
                padding: EdgeInsets.all(20.w),
                children: [
                  RecordsStatsSummary(achievements: achievements),
                  SizedBox(height: 24.h),
                  AnimatedMilestonesList(milestones: achievements.milestones),
                ],
              ),
            );
          }

          if (state is AchievementsEmpty) {
            return RecordsEmptyState(message: state.message);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
