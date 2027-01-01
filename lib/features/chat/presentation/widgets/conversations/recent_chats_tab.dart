import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../cubits/chat_cubit.dart';
import 'conversation_tile.dart';
import 'tab_empty_state.dart';
import 'tab_error_state.dart';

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
            return TabErrorState(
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
            return TabEmptyState(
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
