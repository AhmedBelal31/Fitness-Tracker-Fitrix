import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/get_it.dart';
import '../../../../core/networking/token_manager.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../generated/l10n.dart';
import '../../../trainer/presentation/cubits/trainees_cubit.dart';
import '../../../user_requests/presentation/cubit/user_requests_cubit.dart';
import '../cubits/chat_cubit.dart';
import '../widgets/conversations/conversations_tabs.dart';

class ConversationsScreen extends StatelessWidget {
  const ConversationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: TokenManager.instance.isTrainer,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                color: ColorsManager.primaryGreen,
              ),
            ),
          );
        }
        final isTrainer = snapshot.data!;
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => di.get<ChatCubit>()..loadConversations(),
            ),
            if (isTrainer)
              BlocProvider(
                create: (_) => di.get<TraineesCubit>()..loadTrainees(),
              )
            else
              BlocProvider(
                create: (_) =>
                    di.get<UserRequestsCubit>()..getAllTrainers(pageSize: 50),
              ),
          ],
          child: ConversationsScreenBody(isTrainer: isTrainer),
        );
      },
    );
  }
}

class ConversationsScreenBody extends StatefulWidget {
  final bool isTrainer;

  const ConversationsScreenBody({super.key, required this.isTrainer});

  @override
  State<ConversationsScreenBody> createState() =>
      _ConversationsScreenBodyState();
}

class _ConversationsScreenBodyState extends State<ConversationsScreenBody>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController = TabController(
    length: 2,
    vsync: this,
  );
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: ColorsManager.getSecondaryGreen(
          context,
        ).withValues(alpha: 0.65),
        title: Text(s.messages),
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(110.h),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) =>
                      setState(() => _searchQuery = value.toLowerCase()),
                  style: TextStyle(fontSize: 14.sp, color: ColorsManager.white),
                  decoration: InputDecoration(
                    hintText: s.search_conversations,
                    hintStyle: TextStyle(
                      fontSize: 14.sp,
                      color: ColorsManager.white,
                    ),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: ColorsManager.white,
                    ),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(
                              Icons.clear,
                              color: ColorsManager.red,
                            ),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: ColorsManager.white.withValues(alpha: 0.15),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 12.h,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24.r),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24.r),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              TabBar(
                controller: _tabController,
                indicatorColor: ColorsManager.white,
                labelColor: ColorsManager.white,
                unselectedLabelColor: ColorsManager.white.withValues(
                  alpha: 0.6,
                ),
                labelStyle: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                ),
                tabs: [
                  Tab(text: s.recent_chats),
                  Tab(text: widget.isTrainer ? s.all_clients : s.all_trainers),
                ],
              ),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          RecentChatsTab(
            searchQuery: _searchQuery,
            isTrainer: widget.isTrainer,
            onExplorePressed: () => _tabController.animateTo(1),
          ),
          widget.isTrainer
              ? AllClientsChatTab(searchQuery: _searchQuery)
              : AllTrainersChatTab(searchQuery: _searchQuery),
        ],
      ),
    );
  }
}
