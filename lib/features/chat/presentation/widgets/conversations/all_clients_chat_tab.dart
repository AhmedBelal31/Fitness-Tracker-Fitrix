import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../trainer/presentation/cubits/trainees_cubit.dart';
import '../../../../trainer/presentation/cubits/trainees_states.dart';
import 'tab_empty_state.dart';
import 'tab_error_state.dart';
import 'trainee_chat_tile.dart';

class AllClientsChatTab extends StatelessWidget {
  final String searchQuery;

  const AllClientsChatTab({super.key, required this.searchQuery});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return RefreshIndicator(
      onRefresh: () => context.read<TraineesCubit>().loadTrainees(),
      color: ColorsManager.getPrimaryGreen(context),
      child: BlocBuilder<TraineesCubit, TraineesState>(
        builder: (context, state) {
          if (state is TraineesLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: ColorsManager.primaryGreen,
              ),
            );
          }
          if (state is TraineesError) {
            return TabErrorState(
              message: state.message,
              onRetry: () => context.read<TraineesCubit>().loadTrainees(),
            );
          }
          if (state is! TraineesLoaded) return const SizedBox.shrink();

          final items = searchQuery.isEmpty
              ? state.trainees
              : state.trainees
                    .where(
                      (t) => (t.fullName ?? '${t.firstName} ${t.lastName}')
                          .toLowerCase()
                          .contains(searchQuery),
                    )
                    .toList();
          if (items.isEmpty) {
            return TabEmptyState(
              icon: searchQuery.isEmpty
                  ? Icons.people_outline
                  : Icons.search_off,
              title: searchQuery.isEmpty ? s.no_clients : s.no_results_found,
              subtitle: searchQuery.isEmpty
                  ? s.add_clients_to_chat
                  : s.try_different_search,
            );
          }
          return ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            itemCount: items.length,
            separatorBuilder: (_, _) => Divider(height: 1, indent: 88.w),
            itemBuilder: (_, i) => TraineeChatTile(trainee: items[i]),
          );
        },
      ),
    );
  }
}
