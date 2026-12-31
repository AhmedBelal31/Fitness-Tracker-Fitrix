import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../exercises/presentation/cubit/sections_cubit.dart';
import '../../../notifications/presentation/cubit/notifications_cubit.dart';
import '../widgets/user_widgets/user_home_custom_exercises.dart';
import '../widgets/user_widgets/user_home_header.dart';
import '../widgets/user_widgets/user_home_records.dart';
import '../widgets/user_widgets/user_home_sections.dart';
import 'user_widgets/quick_actions_card.dart';

class UserHomeScreenBody extends StatefulWidget {
  const UserHomeScreenBody({super.key});

  @override
  State<UserHomeScreenBody> createState() => _UserHomeScreenBodyState();
}

class _UserHomeScreenBodyState extends State<UserHomeScreenBody>
    with SingleTickerProviderStateMixin {
  late AnimationController _refreshController;

  @override
  void initState() {
    super.initState();
    _refreshController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _refreshController.forward();
    context.read<NotificationsCubit>().fetchUnreadCount();
  }

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    _refreshController.reset();
    await context.read<SectionsCubit>().loadSections();
    _refreshController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _onRefresh,
          color: ColorsManager.getPrimaryGreen(context),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
                  child: const UserHomeHeader(),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 12.h,
                  ),
                  child: const QuickActionsCard(),
                ),
              ),

              // SliverToBoxAdapter(
              //   child: Padding(
              //     padding: EdgeInsets.symmetric(
              //       horizontal: 20.w,
              //       vertical: 24.h,
              //     ),
              //     child: _buildMotivationalBanner(),
              //   ),
              // ),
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
          ),
        ),
      ),
      // floatingActionButton: BlocProvider(
      //   create: (_) => di.get<ChatCubit>()..getUnreadCount(),
      //   child: BlocBuilder<ChatCubit, ChatState>(
      //     builder: (context, state) {
      //       final unreadCount = state is UnreadCountLoaded ? state.count : null;
      //       return AnimatedChatFAB(unreadCount: unreadCount);
      //     },
      //   ),
      // ),
    );
  }
}
