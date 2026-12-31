import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/get_it.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../exercises/presentation/cubit/sections_cubit.dart';
import '../../../notifications/presentation/cubit/notifications_cubit.dart';
import '../../../trainer/presentation/cubits/trainer_dashboard_cubit.dart';
import '../widgets/trainer_home/my_training_tab.dart';
import '../widgets/trainer_home/trainer_home_tab_bar.dart';
import '../widgets/trainer_home/trainer_mode_tab.dart';
import '../widgets/user_widgets/user_home_header.dart';

class TrainerHomeScreen extends StatelessWidget {
  const TrainerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => di.get<TrainerDashboardCubit>()..loadDashboard(),
        ),
        BlocProvider(create: (_) => di.get<SectionsCubit>()..loadSections()),
        BlocProvider(
          create: (_) => di.get<NotificationsCubit>()..fetchUnreadCount(),
        ),
      ],
      child: const TrainerHomeScreenBody(),
    );
  }
}

class TrainerHomeScreenBody extends StatefulWidget {
  const TrainerHomeScreenBody({super.key});

  @override
  State<TrainerHomeScreenBody> createState() => _TrainerHomeScreenBodyState();
}

class _TrainerHomeScreenBodyState extends State<TrainerHomeScreenBody>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    await Future.wait([
      context.read<TrainerDashboardCubit>().loadDashboard(),
      context.read<SectionsCubit>().loadSections(),
      context.read<NotificationsCubit>().fetchUnreadCount(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
              child: const UserHomeHeader(),
            ),
            TrainerHomeTabBar(controller: _tabController),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _onRefresh,
                color: ColorsManager.getPrimaryGreen(context),
                child: TabBarView(
                  controller: _tabController,
                  children: const [MyTrainingTab(), TrainerModeTab()],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
