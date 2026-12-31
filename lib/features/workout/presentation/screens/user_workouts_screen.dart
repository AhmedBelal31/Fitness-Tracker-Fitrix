import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../generated/l10n.dart';
import '../cubit/workouts_cubit.dart';
import '../cubit/workouts_state.dart';
import '../widgets/create_workout_dialog.dart';
import '../widgets/user_workouts/user_workouts_app_bar.dart';
import '../widgets/user_workouts/user_workouts_body.dart';
import '../widgets/user_workouts/user_workouts_filter_chips.dart';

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
    final isVisible = widget.isVisible;
    if (isVisible != null &&
        !(oldWidget.isVisible?.call() ?? false) &&
        isVisible()) {
      _loadWorkouts();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadWorkouts() {
    if (mounted && (widget.isVisible?.call() ?? true)) {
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: UserWorkoutsAppBar(
        isSearching: _isSearching,
        showBackButton: widget.isVisible == null,
        searchController: _searchController,
        searchDate: _searchDate,
        onToggleSearch: _toggleSearch,
        onSelectSearchDate: _selectSearchDate,
        onClearSearchDate: () => setState(() {
          _searchDate = null;
          _searchController.clear();
        }),
        onOpenFilter: () => showUserWorkoutsFilterSheet(
          context: context,
          selectedFilter: _selectedFilter,
          onSelected: (v) => setState(() => _selectedFilter = v),
        ),
      ),
      body: UserWorkoutsBody(
        selectedFilter: _selectedFilter,
        searchDate: _searchDate,
        pendingNavigationSessionId: _pendingNavigationSessionId,
        onRefresh: () async => _loadWorkouts(),
        onFilterSelected: (v) => setState(() => _selectedFilter = v),
        onReturnFromDetails: _loadWorkouts,
        onPendingNavigationHandled: () =>
            setState(() => _pendingNavigationSessionId = null),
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
          S.of(context).create_workout,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
