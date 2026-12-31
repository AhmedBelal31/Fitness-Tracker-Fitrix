import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theming/app_colors.dart';
import '../cubit/notifications_cubit.dart';
import '../cubit/notifications_state.dart';
import '../widgets/empty_notifications_widget.dart';
import '../widgets/notifications/mark_all_read_banner.dart';
import '../widgets/notifications/notifications_error_view.dart';
import '../widgets/notifications/notifications_header.dart';
import '../widgets/notifications/notifications_sliver_list.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<NotificationsCubit>().refresh();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.9) {
      context.read<NotificationsCubit>().loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.getScaffoldBackground(context),
      body: SafeArea(
        child: CustomScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(),
          slivers: [
            const SliverToBoxAdapter(child: NotificationsHeader()),
            SliverToBoxAdapter(
              child: BlocBuilder<NotificationsCubit, NotificationsState>(
                builder: (context, state) {
                  if (state is NotificationsLoaded && state.unreadCount > 0) {
                    return MarkAllReadBanner(
                      unreadCount: state.unreadCount,
                      onTap: () =>
                          context.read<NotificationsCubit>().markAllAsRead(),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Divider(indent: 20, endIndent: 20),
              ),
            ),
            BlocBuilder<NotificationsCubit, NotificationsState>(
              builder: (context, state) {
                if (state is NotificationsLoading) {
                  return SliverFillRemaining(
                    child: Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation(
                          ColorsManager.getPrimaryGreen(context),
                        ),
                      ),
                    ),
                  );
                }

                if (state is NotificationsError) {
                  return SliverFillRemaining(
                    child: NotificationsErrorView(
                      message: state.message,
                      onRetry: () =>
                          context.read<NotificationsCubit>().refresh(),
                    ),
                  );
                }

                if (state is NotificationsLoaded) {
                  if (state.notifications.isEmpty) {
                    return const SliverFillRemaining(
                      child: EmptyNotificationsWidget(),
                    );
                  }
                  return NotificationsSliverList(
                    notifications: state.notifications,
                    hasMore: state.hasMore,
                  );
                }

                return const SliverFillRemaining(child: SizedBox.shrink());
              },
            ),
          ],
        ),
      ),
    );
  }
}
