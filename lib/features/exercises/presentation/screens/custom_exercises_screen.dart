import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/app_colors.dart';
import '../cubit/custom_exercises_cubit.dart';
import '../cubit/custom_exercises_state.dart';
import '../widgets/custom_exercises/custom_exercises_body.dart';
import '../widgets/custom_exercises/custom_exercises_fab.dart';

class CustomExercisesScreen extends StatefulWidget {
  const CustomExercisesScreen({super.key});

  @override
  State<CustomExercisesScreen> createState() => _CustomExercisesScreenState();
}

class _CustomExercisesScreenState extends State<CustomExercisesScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String? _selectedDifficulty;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    )..forward();
    _loadCustomExercises();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _loadCustomExercises() {
    context.read<CustomExercisesCubit>().loadCustomExercises(
      difficulty: _selectedDifficulty,
    );
  }

  void _handleSearch(String query) {
    setState(() => _searchQuery = query.toLowerCase());
  }

  void _handleFilterChange(String? difficulty) {
    setState(() => _selectedDifficulty = difficulty);
    _loadCustomExercises();
  }

  void _clearFilters() {
    setState(() {
      _searchQuery = '';
      _selectedDifficulty = null;
      _searchController.clear();
    });
    _loadCustomExercises();
  }

  Future<void> _navigateToSelectSection() async {
    final result = await Navigator.pushNamed(context, Routes.selectSection);
    if (result == true && mounted) _loadCustomExercises();
  }

  void _handleStateChanges(BuildContext context, CustomExercisesState state) {
    if (state is CustomExercisesError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(state.message),
          backgroundColor: ColorsManager.error,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          duration: const Duration(seconds: 4),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: BlocConsumer<CustomExercisesCubit, CustomExercisesState>(
          listener: _handleStateChanges,
          builder: (context, state) => CustomExercisesBody(
            state: state,
            searchController: _searchController,
            searchQuery: _searchQuery,
            selectedDifficulty: _selectedDifficulty,
            animationController: _animationController,
            onBackPressed: () => Navigator.pop(context),
            onSearch: _handleSearch,
            onFilterChanged: _handleFilterChange,
            onCreateTap: _navigateToSelectSection,
            onClearFilters: _clearFilters,
            onExerciseTap: (exercise) => Navigator.pushNamed(
              context,
              Routes.exerciseDetails,
              arguments: exercise,
            ),
            onExerciseDelete: (id) =>
                context.read<CustomExercisesCubit>().deleteCustomExercise(id),
            onRefresh: _loadCustomExercises,
          ),
        ),
      ),
      floatingActionButton: CustomExercisesFab(
        animationController: _animationController,
        onPressed: _navigateToSelectSection,
      ),
    );
  }
}
