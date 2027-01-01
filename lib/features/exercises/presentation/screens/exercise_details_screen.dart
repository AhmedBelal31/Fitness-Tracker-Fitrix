import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/routing/routes.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/exercise_model.dart';
import '../widgets/exercise_details/exercise_add_to_workout_button.dart';
import '../widgets/exercise_details/exercise_hero_app_bar.dart';
import '../widgets/exercise_details/exercise_info_cards_row.dart';
import '../widgets/exercise_details/exercise_progress_fab.dart';
import '../widgets/exercise_details/exercise_text_section.dart';
import '../widgets/exercise_details/exercise_title_section.dart';

class ExerciseDetailsScreen extends StatefulWidget {
  final ExerciseModel exercise;

  const ExerciseDetailsScreen({super.key, required this.exercise});

  @override
  State<ExerciseDetailsScreen> createState() => _ExerciseDetailsScreenState();
}

class _ExerciseDetailsScreenState extends State<ExerciseDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _contentController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _contentController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _contentController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _contentController,
            curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
          ),
        );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _contentController,
        curve: const Interval(0.2, 0.8, curve: Curves.elasticOut),
      ),
    );
    _contentController.forward();
  }

  @override
  void dispose() {
    _contentController.dispose();
    super.dispose();
  }

  void _navigateToProgress() {
    Navigator.pushNamed(
      context,
      Routes.exerciseProgress,
      arguments: widget.exercise,
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final exercise = widget.exercise;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          ExerciseHeroAppBar(
            exercise: exercise,
            onProgressPressed: _navigateToProgress,
          ),
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ExerciseTitleSection(
                        exercise: exercise,
                        controller: _contentController,
                      ),
                      SizedBox(height: 24.h),
                      ExerciseInfoCardsRow(
                        exercise: exercise,
                        controller: _contentController,
                      ),
                      SizedBox(height: 24.h),
                      ExerciseTextSection(
                        title: s.description,
                        content: exercise.description,
                        controller: _contentController,
                        index: 2,
                      ),
                      ExerciseTextSection(
                        title: s.instructions,
                        content: exercise.instructions,
                        controller: _contentController,
                        index: 3,
                      ),
                      ExerciseAddToWorkoutButton(
                        exercise: exercise,
                        controller: _contentController,
                        scaleAnimation: _scaleAnimation,
                      ),
                      SizedBox(height: 40.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 100.h)),
        ],
      ),
      floatingActionButton: ExerciseProgressFab(
        exerciseId: exercise.id,
        onPressed: _navigateToProgress,
      ),
    );
  }
}
