import 'package:flutter/material.dart';
import '../../../domain/entities/workout_session_entity.dart';
import '../workout_header_section.dart';

class WorkoutHeaderSectionWrapper extends StatefulWidget {
  final WorkoutSessionEntity workout;

  const WorkoutHeaderSectionWrapper({super.key, required this.workout});

  @override
  State<WorkoutHeaderSectionWrapper> createState() =>
      _WorkoutHeaderSectionWrapperState();
}

class _WorkoutHeaderSectionWrapperState
    extends State<WorkoutHeaderSectionWrapper>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SliverPersistentHeader(
      pinned: true,
      delegate: WorkoutHeaderSection(
        workout: widget.workout,
        animation: _controller,
      ),
    );
  }
}
