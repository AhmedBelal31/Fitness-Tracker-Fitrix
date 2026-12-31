import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../core/helpers/snackbar_manager.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../generated/l10n.dart';
import '../cubit/workouts_cubit.dart';
import '../cubit/workouts_state.dart';
import '../widgets/create_workout_dialog.dart';
import '../widgets/user_workouts/user_workout_card.dart';
import '../widgets/user_workouts/user_workouts_empty_state.dart';
import '../widgets/user_workouts/user_workouts_filter_chips.dart';
import '../widgets/user_workouts/user_workouts_filter_helper.dart';
import '../widgets/user_workouts/user_workouts_search_bar.dart';
import '../widgets/workout_stats_row.dart';

class UserWorkoutsScreen extends StatefulWidget {
  final bool Function()? isVisible;

  const UserWorkoutsScreen({super.key, this.isVisible});

  @override
  State<UserWorkoutsScreen> createState() => _UserWorkoutsScreenState();
}

class _UserWorkoutsScreenState extends State<UserWorkoutsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'all';
  String? _pendingNavigationSessionId;
  DateTime? _searchDate;
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _loadWorkouts();
  }

  @override
  void didUpdateWidget(UserWorkoutsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isVisible != null) {
      final wasVisible = oldWidget.isVisible?.call() ?? false;
      if (!wasVisible && widget.isVisible!()) _loadWorkouts();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadWorkouts() {
    if (widget.isVisible == null || widget.isVisible!()) {
      context.read<WorkoutsCubit>().loadWorkoutHistory();
    }
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchDate = null;
        _searchController.clear();
      }
    });
  }

  Future<void> _selectSearchDate() async {
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _searchDate ?? now,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (pickedDate != null && mounted) {
      setState(() {
        _searchDate = pickedDate;
        _searchController.text = DateFormat('MMM d, yyyy').format(pickedDate);
      });
    }
  }

  void _createNewWorkout() {
    showDialog<void>(
      context: context,
      builder: (_) => CreateWorkoutDialog(
        onConfirm: (date, notes) async {
          await context.read<WorkoutsCubit>().createWorkoutSession(
            date: date,
            notes: notes,
          );
          if (!mounted) return;
          final state = context.read<WorkoutsCubit>().state;
          if (state is WorkoutSessionLoaded) {
            setState(() => _pendingNavigationSessionId = state.session.id);
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: _isSearching
            ? UserWorkoutsSearchField(
                controller: _searchController,
                searchDate: _searchDate,
                onTap: _selectSearchDate,
              )
            : Text(
                s.my_workouts,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: ColorsManager.getPrimaryText(context),
                ),
              ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        iconTheme: IconThemeData(color: ColorsManager.getPrimaryText(context)),
        leading: _isSearching
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: _toggleSearch,
              )
            : null,
        automaticallyImplyLeading: widget.isVisible == null,
        actions: [
          if (!_isSearching) ...[
            IconButton(
              icon: Icon(Icons.search, color: primaryGreen),
              onPressed: _toggleSearch,
            ),
            IconButton(
              icon: Icon(Icons.filter_list, color: primaryGreen),
              onPressed: () => showUserWorkoutsFilterSheet(
                context: context,
                selectedFilter: _selectedFilter,
                onSelected: (v) => setState(() => _selectedFilter = v),
              ),
            ),
          ] else if (_searchDate != null)
            IconButton(
              icon: const Icon(Icons.clear, color: ColorsManager.error),
              onPressed: () => setState(() {
                _searchDate = null;
                _searchController.clear();
              }),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => _loadWorkouts(),
        color: ColorsManager.primaryGreen,
        child: BlocConsumer<WorkoutsCubit, WorkoutsState>(
          listenWhen: (_, current) =>
              current is WorkoutsError ||
              (current is WorkoutSessionLoaded &&
                  _pendingNavigationSessionId != null),
          listener: (context, state) {
            if (state is WorkoutsError) {
              SnackBarManager.showError(context, state.message);
              if (_pendingNavigationSessionId != null) {
                setState(() => _pendingNavigationSessionId = null);
              }
            } else if (state is WorkoutSessionLoaded &&
                _pendingNavigationSessionId != null) {
              SnackBarManager.showSuccess(
                context,
                S.of(context).workout_session_created,
              );
              final sessionId = _pendingNavigationSessionId;
              _pendingNavigationSessionId = null;
              Navigator.pushNamed(
                context,
                Routes.workoutDetails,
                arguments: sessionId,
              ).then((_) {
                if (mounted) _loadWorkouts();
              });
            }
          },
          buildWhen: (previous, current) =>
              !(current is WorkoutsLoading &&
                  _pendingNavigationSessionId != null) &&
              !(current is WorkoutSessionLoaded &&
                  _pendingNavigationSessionId != null) &&
              current is! WorkoutsUpdating &&
              (current is WorkoutHistoryLoaded ||
                  (current is WorkoutsLoading &&
                      previous is! WorkoutHistoryLoaded)),
          builder: (context, state) {
            if (state is WorkoutsLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  color: ColorsManager.primaryGreen,
                ),
              );
            }
            if (state is! WorkoutHistoryLoaded) {
              return UserWorkoutsEmptyState(isSearching: _searchDate != null);
            }
            final workouts = filterUserWorkouts(
              sessions: state.sessions,
              selectedFilter: _selectedFilter,
              searchDate: _searchDate,
            );
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(20.w),
              children: [
                if (_searchDate != null)
                  UserWorkoutsSearchBanner(
                    searchDate: _searchDate!,
                    resultCount: workouts.length,
                  )
                else
                  WorkoutStatsRow(sessions: state.sessions),
                SizedBox(height: 24.h),
                UserWorkoutsFilterChips(
                  selectedFilter: _selectedFilter,
                  onSelected: (v) => setState(() => _selectedFilter = v),
                ),
                SizedBox(height: 24.h),
                UserWorkoutsSectionHeader(
                  isSearching: _searchDate != null,
                  count: workouts.length,
                ),
                SizedBox(height: 16.h),
                if (workouts.isEmpty)
                  UserWorkoutsEmptyState(isSearching: _searchDate != null)
                else
                  for (final workout in workouts)
                    UserWorkoutCard(
                      workout: workout,
                      onTap: () => Navigator.pushNamed(
                        context,
                        Routes.workoutDetails,
                        arguments: workout.id,
                      ).then((_) => _loadWorkouts()),
                    ),
              ],
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'create_workout_fab',
        onPressed: _createNewWorkout,
        backgroundColor: primaryGreen,
        foregroundColor: isDark
            ? ColorsManager.darkScaffold
            : ColorsManager.white,
        icon: const Icon(Icons.add),
        label: Text(
          s.create_workout,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
