import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitrix/core/di/get_it.dart';
import '../../../../../generated/l10n.dart';
import '../../cubit/achievements_cubit.dart';
import '../../cubit/achievements_state.dart';
import '../../screens/all_records_screen.dart';
import 'records/home_milestones_animated_list.dart';
import 'records/home_records_empty_state.dart';
import 'records/home_records_error_state.dart';
import 'records/home_records_loading_state.dart';
import 'records/home_records_refreshing_indicator.dart';
import 'user_home_section_header.dart';

class UserHomeRecords extends StatelessWidget {
  const UserHomeRecords({super.key});

  bool _shouldShowSeeAll(AchievementsState state) {
    if (state is AchievementsLoaded) {
      return state.achievements.milestones.isNotEmpty;
    }
    if (state is AchievementsRefreshing) {
      return state.currentAchievements.milestones.isNotEmpty;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return BlocProvider(
      create: (_) => di<AchievementsCubit>()..loadAchievements(),
      child: BlocBuilder<AchievementsCubit, AchievementsState>(
        builder: (context, state) {
          return TweenAnimationBuilder<double>(
            duration: const Duration(milliseconds: 800),
            tween: Tween<double>(begin: 0, end: 1),
            builder: (context, value, child) {
              return Opacity(
                opacity: value.clamp(0.0, 1.0),
                child: Transform.translate(
                  offset: Offset(0, 30 * (1 - value)),
                  child: child,
                ),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UserHomeSectionHeader(
                  title: s.personal_records,
                  onSeeAll: _shouldShowSeeAll(state)
                      ? () {
                          final achievementsCubit = context
                              .read<AchievementsCubit>();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  AllRecordsScreen(cubit: achievementsCubit),
                            ),
                          );
                        }
                      : null,
                ),
                SizedBox(height: 16.h),
                _UserHomeRecordsContent(state: state),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _UserHomeRecordsContent extends StatelessWidget {
  final AchievementsState state;

  const _UserHomeRecordsContent({required this.state});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final current = state;

    if (current is AchievementsLoading) {
      return const HomeRecordsLoadingState();
    }
    if (current is AchievementsError) {
      return HomeRecordsErrorState(
        message: current.message,
        onRetry: () => context.read<AchievementsCubit>().loadAchievements(),
      );
    }
    if (current is AchievementsLoaded) {
      final milestones = current.achievements.milestones;
      if (milestones.isEmpty) {
        return HomeRecordsEmptyState(message: s.no_personal_records_yet);
      }
      return HomeMilestonesAnimatedList(milestones: milestones);
    }
    if (current is AchievementsRefreshing) {
      return Stack(
        children: [
          HomeMilestonesAnimatedList(
            milestones: current.currentAchievements.milestones,
          ),
          const Positioned(
            top: 0,
            right: 0,
            child: HomeRecordsRefreshingIndicator(),
          ),
        ],
      );
    }
    if (current is AchievementsEmpty) {
      return HomeRecordsEmptyState(message: current.message);
    }
    return const SizedBox.shrink();
  }
}
