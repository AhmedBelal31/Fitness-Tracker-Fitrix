import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/get_it.dart';

//
//
//             await Future.delayed(const Duration(seconds: 1));
//                 // Welcome Header
//
//                 // Quick Stats
//                 _buildQuickStats(s, dashboard.workoutStats),
//
//                 // Workout Sections
//                 _buildSectionHeader(context, s.workout_sections),
//                 _buildSectionsGrid(context, sections),
//
//                 // Quick Actions
//                 _buildQuickActions(context, s),
//
//                 // Recent Workouts
//                 _buildSectionHeader(
//                   context,
//                   s.recent_workouts,
//                     dashboard.recentWorkouts!.isNotEmpty)
//                   ...dashboard.recentWorkouts!
//                       .take(3)
//                       .toList()
//                       .asMap()
//                       .entries
//                       .map(
//                         (entry) => Padding(
//                 else
//                   _buildEmptyState(s.no_recent_workouts),
//
//                 // Body Progress
//                   _buildSectionHeader(context, s.body_progress),
//
//                 // Personal Records
//                 _buildSectionHeader(context, s.personal_records),
//                     dashboard.personalRecords!.isNotEmpty)
//                   _buildPersonalRecords(context, dashboard.personalRecords!)
//                 else
//                   _buildEmptyState(s.no_personal_records_yet),
//
//
//             Navigator.pushNamed(
//               context,
//               Routes.sectionExercises,
//
//         // Start Workout Button
//               ScaffoldMessenger.of(context).showSnackBar(
//
//         // Secondary Actions
//                   Navigator.pushNamed(context, Routes.customExercises);
//                   s.custom,
//                   ScaffoldMessenger.of(context).showSnackBar(
//                   s.log,
//
//     BuildContext context,
//     String title, {
//     String? actionText,
//     VoidCallback? onAction,
//   }) {
//               actionText,
//
//             .take(3)
//             .map(
//               (record) => Padding(
//                         Icons.emoji_events,
//                             record.exerciseName,
//                       Icons.chevron_right,
//             .toList(),
//
//               Icons.inbox_outlined,

import '../../../exercises/presentation/cubit/sections_cubit.dart';
import '../widgets/user_home_screen_body.dart';

class UserHomeScreen extends StatelessWidget {
  const UserHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.get<SectionsCubit>()..loadSections(),
      child: const UserHomeScreenBody(),
    );
  }
}
