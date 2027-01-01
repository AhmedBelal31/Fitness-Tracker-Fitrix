import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../user_requests/presentation/cubit/user_requests_cubit.dart';
import '../../../../user_requests/presentation/cubit/user_requests_state.dart';
import 'tab_empty_state.dart';
import 'tab_error_state.dart';
import 'trainer_chat_tile.dart';

class AllTrainersChatTab extends StatelessWidget {
  final String searchQuery;

  const AllTrainersChatTab({super.key, required this.searchQuery});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return RefreshIndicator(
      onRefresh: () =>
          context.read<UserRequestsCubit>().getAllTrainers(pageSize: 50),
      color: ColorsManager.getPrimaryGreen(context),
      child: BlocBuilder<UserRequestsCubit, UserRequestsState>(
        builder: (context, state) {
          if (state is! UserRequestsData) {
            return const Center(
              child: CircularProgressIndicator(
                color: ColorsManager.primaryGreen,
              ),
            );
          }
          final trainers = state.trainers ?? [];
          if (state.isTrainersLoading && trainers.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(
                color: ColorsManager.primaryGreen,
              ),
            );
          }
          final error = state.error;
          if (error != null && trainers.isEmpty) {
            return TabErrorState(
              message: error,
              onRetry: () => context.read<UserRequestsCubit>().getAllTrainers(
                pageSize: 50,
              ),
            );
          }
          final items = searchQuery.isEmpty
              ? trainers
              : trainers
                    .where((t) => t.name.toLowerCase().contains(searchQuery))
                    .toList();
          if (items.isEmpty) {
            return TabEmptyState(
              icon: searchQuery.isEmpty
                  ? Icons.people_outline
                  : Icons.search_off,
              title: searchQuery.isEmpty ? s.no_trainers : s.no_results_found,
              subtitle: searchQuery.isEmpty
                  ? s.no_trainers_available
                  : s.try_different_search,
            );
          }
          return ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            itemCount: items.length,
            separatorBuilder: (_, _) => Divider(height: 1, indent: 88.w),
            itemBuilder: (_, i) => TrainerChatTile(trainer: items[i]),
          );
        },
      ),
    );
  }
}
