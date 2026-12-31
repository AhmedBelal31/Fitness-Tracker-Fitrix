import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../../trainer/presentation/cubits/trainees_cubit.dart';
import '../../../../trainer/presentation/cubits/trainees_states.dart';
import '../../../../user_requests/presentation/cubit/user_requests_cubit.dart';
import '../../../../user_requests/presentation/cubit/user_requests_state.dart';
import '../../cubits/chat_cubit.dart';
import 'conversation_tile.dart';
import 'trainee_chat_tile.dart';
import 'trainer_chat_tile.dart';

class _TabErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _TabErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.error_outline, size: 64.sp, color: ColorsManager.error),
        SizedBox(height: 16.h),
        Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14.sp, color: ColorsManager.error),
        ),
        SizedBox(height: 16.h),
        ElevatedButton(onPressed: onRetry, child: Text(S.of(context).retry)),
      ],
    ),
  );
}

class _TabEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? action;

  const _TabEmptyState({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.action,
  });

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 64.sp,
            color: ColorsManager.getSecondaryText(context),
          ),
          SizedBox(height: 16.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: ColorsManager.getPrimaryText(context),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14.sp,
              color: ColorsManager.getSecondaryText(context),
            ),
          ),
          if (action != null) ...[SizedBox(height: 16.h), action!],
        ],
      ),
    ),
  );
}

class RecentChatsTab extends StatelessWidget {
  final String searchQuery;
  final bool isTrainer;
  final VoidCallback onExplorePressed;

  const RecentChatsTab({
    super.key,
    required this.searchQuery,
    required this.isTrainer,
    required this.onExplorePressed,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return RefreshIndicator(
      onRefresh: () => context.read<ChatCubit>().loadConversations(),
      color: primaryGreen,
      child: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          if (state is ChatLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: ColorsManager.primaryGreen,
              ),
            );
          }
          if (state is ChatError) {
            return _TabErrorState(
              message: state.message,
              onRetry: () => context.read<ChatCubit>().loadConversations(),
            );
          }
          if (state is! ConversationsLoaded) return const SizedBox.shrink();

          final items = searchQuery.isEmpty
              ? state.conversations
              : state.conversations
                    .where(
                      (c) =>
                          c.otherUserName.toLowerCase().contains(searchQuery),
                    )
                    .toList();
          if (items.isEmpty) {
            return _TabEmptyState(
              icon: searchQuery.isEmpty
                  ? Icons.chat_bubble_outline
                  : Icons.search_off,
              title: searchQuery.isEmpty
                  ? s.no_conversations
                  : s.no_results_found,
              subtitle: searchQuery.isEmpty
                  ? s.start_chatting_with_clients_tab
                  : s.try_different_search,
              action: searchQuery.isEmpty
                  ? ElevatedButton.icon(
                      onPressed: onExplorePressed,
                      icon: const Icon(Icons.people),
                      label: Text(
                        isTrainer ? s.view_all_clients : s.view_all_trainers,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                      ),
                    )
                  : null,
            );
          }
          return ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            itemCount: items.length,
            separatorBuilder: (_, _) => Divider(
              height: 1,
              indent: 88.w,
              color: isDark
                  ? ColorsManager.darkBorder
                  : ColorsManager.lightBorder,
            ),
            itemBuilder: (_, i) => ConversationTile(conversation: items[i]),
          );
        },
      ),
    );
  }
}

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
            return _TabErrorState(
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
            return _TabEmptyState(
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
          if (state.error != null && trainers.isEmpty) {
            return _TabErrorState(
              message: state.error!,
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
            return _TabEmptyState(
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
