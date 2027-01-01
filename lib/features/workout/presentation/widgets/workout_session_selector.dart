import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../exercises/data/models/exercise_model.dart';
import '../cubit/workouts_cubit.dart';
import '../cubit/workouts_state.dart';
import 'session_selector/create_session_confirm_dialog.dart';
import 'session_selector/workout_session_card.dart';
import 'session_selector/workout_session_selector_empty.dart';

class WorkoutSessionSelector extends StatefulWidget {
  final ExerciseModel exercise;
  final Function(String sessionId) onSessionSelected;

  const WorkoutSessionSelector({
    super.key,
    required this.exercise,
    required this.onSessionSelected,
  });

  @override
  State<WorkoutSessionSelector> createState() => _WorkoutSessionSelectorState();
}

class _WorkoutSessionSelectorState extends State<WorkoutSessionSelector> {
  @override
  void initState() {
    super.initState();
    context.read<WorkoutsCubit>().loadWorkoutHistory();
  }

  Future<void> _createNewSession() async {
    final s = S.of(context);
    final confirmed = await showCreateSessionConfirmDialog(context);
    if (!confirmed || !mounted) return;
    context.read<WorkoutsCubit>().createWorkoutSession(
      date: DateTime.now(),
      notes: null,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(s.session_created),
        backgroundColor: ColorsManager.success,
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark
        ? ColorsManager.darkBorder
        : ColorsManager.lightBorder;

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 8.h),
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: borderColor,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.select_workout,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: ColorsManager.getPrimaryText(context),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        widget.exercise.name,
                        style: TextStyle(
                          fontSize: 14,
                          color: ColorsManager.getSecondaryText(context),
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: _createNewSession,
                    icon: Icon(
                      Icons.add_circle,
                      color: ColorsManager.getPrimaryGreen(context),
                      size: 28.sp,
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: borderColor),
            Expanded(
              child: BlocBuilder<WorkoutsCubit, WorkoutsState>(
                builder: (context, state) {
                  if (state is WorkoutsLoading) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: ColorsManager.getPrimaryGreen(context),
                      ),
                    );
                  }
                  if (state is WorkoutHistoryLoaded &&
                      state.sessions.isNotEmpty) {
                    return ListView.separated(
                      controller: scrollController,
                      padding: EdgeInsets.all(20.w),
                      itemCount: state.sessions.length,
                      separatorBuilder: (_, _) => SizedBox(height: 12.h),
                      itemBuilder: (context, index) {
                        final session = state.sessions[index];
                        return WorkoutSessionCard(
                          session: session,
                          onSelected: () {
                            widget.onSessionSelected(session.id);
                            Navigator.pop(context);
                          },
                        );
                      },
                    );
                  }
                  return WorkoutSessionSelectorEmpty(
                    onCreateSession: _createNewSession,
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
