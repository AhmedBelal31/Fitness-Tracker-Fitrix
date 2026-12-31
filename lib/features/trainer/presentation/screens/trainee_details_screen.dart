import 'package:fitrix/core/di/get_it.dart';
import 'package:fitrix/core/routing/routes.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../chat/presentation/cubits/chat_cubit.dart';
import '../../../workout/presentation/cubit/workouts_cubit.dart';
import '../../data/models/trainee_data.dart';
import '../cubits/trainee_progress_cubit.dart';
import '../widgets/trainee_details/trainee_details_app_bar.dart';
import '../widgets/trainee_details/trainee_info_card.dart';
import '../widgets/trainee_details/trainee_overview_tab.dart';
import '../widgets/trainee_details/trainee_workouts_tab.dart';

class TraineeDetailsScreen extends StatelessWidget {
  final TraineeData trainee;

  const TraineeDetailsScreen({super.key, required this.trainee});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              di.get<TraineeProgressCubit>()
                ..loadProgress(traineeId: trainee.id),
        ),
        BlocProvider(
          create: (_) =>
              WorkoutsCubit(repository: di.get())
                ..loadWorkoutHistoryForTrainee(traineeId: trainee.id),
        ),
      ],
      child: TraineeDetailsScreenBody(trainee: trainee),
    );
  }
}

class TraineeDetailsScreenBody extends StatefulWidget {
  final TraineeData trainee;

  const TraineeDetailsScreenBody({super.key, required this.trainee});

  @override
  State<TraineeDetailsScreenBody> createState() =>
      _TraineeDetailsScreenBodyState();
}

class _TraineeDetailsScreenBodyState extends State<TraineeDetailsScreenBody>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  String? _navigatingToWorkoutId;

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

  Future<void> _openChat() async {
    final cubit = ChatCubit(repository: di.get());
    await cubit.getOrCreateConversation(otherUserId: widget.trainee.id);
    final state = cubit.state;
    if (state is MessagesLoaded && mounted) {
      Navigator.pushNamed(
        context,
        Routes.chat,
        arguments: {
          'conversationId': state.conversation.id,
          'otherUserId': widget.trainee.id,
          'otherUserName':
              widget.trainee.fullName ??
              '${widget.trainee.firstName} ${widget.trainee.lastName}',
        },
      );
    }
  }

  Future<void> _openWorkoutDetails(String workoutId) async {
    setState(() => _navigatingToWorkoutId = workoutId);
    await Navigator.pushNamed(
      context,
      Routes.workoutDetails,
      arguments: workoutId,
    );
    if (!mounted) return;
    setState(() => _navigatingToWorkoutId = null);
    context.read<WorkoutsCubit>().loadWorkoutHistoryForTrainee(
      traineeId: widget.trainee.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: NestedScrollView(
        headerSliverBuilder: (_, _) => [
          TraineeDetailsAppBar(
            trainee: widget.trainee,
            onChatPressed: _openChat,
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: TraineeSliverTabBarDelegate(
              TabBar(
                controller: _tabController,
                indicatorColor: ColorsManager.getPrimaryGreen(context),
                labelColor: ColorsManager.getPrimaryText(context),
                unselectedLabelColor: ColorsManager.getSecondaryText(context),
                tabs: [
                  Tab(text: s.overview),
                  Tab(text: s.workouts),
                ],
              ),
              Theme.of(context).scaffoldBackgroundColor,
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            TraineeOverviewTab(trainee: widget.trainee),
            TraineeWorkoutsTab(
              traineeId: widget.trainee.id,
              navigatingToWorkoutId: _navigatingToWorkoutId,
              onWorkoutTap: _openWorkoutDetails,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(
            context,
            Routes.createWorkoutForClient,
            arguments: widget.trainee,
          ).then((_) {
            if (context.mounted) {
              context.read<WorkoutsCubit>().loadWorkoutHistoryForTrainee(
                traineeId: widget.trainee.id,
              );
            }
          });
        },
        backgroundColor: ColorsManager.getSecondaryGreen(context),
        icon: const Icon(Icons.add, color: Colors.black),
        label: Text(
          s.create_workout,
          style: TextStyles.font16WhiteRegular.copyWith(color: Colors.black),
        ),
      ),
    );
  }
}
