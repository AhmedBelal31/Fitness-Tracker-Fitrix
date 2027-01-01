import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/workout_session_model.dart';
import 'workout_stats/framed_stat_card.dart';
import 'workout_stats/stat_card_data.dart';

export 'workout_stats/framed_stat_card.dart';
export 'workout_stats/stat_card_data.dart';

class WorkoutStatsRow extends StatefulWidget {
  final List<WorkoutSessionModel> sessions;

  const WorkoutStatsRow({super.key, required this.sessions});

  @override
  State<WorkoutStatsRow> createState() => _WorkoutStatsRowState();
}

class _WorkoutStatsRowState extends State<WorkoutStatsRow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  List<StatCardData> _stats = [];
  List<StatCardData> _displayStats = [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 2000), () {
          if (!mounted || _displayStats.isEmpty) return;
          setState(() {
            final first = _displayStats.removeAt(0);
            _displayStats.add(first);
          });
          _controller
            ..reset()
            ..forward();
        });
      }
    });
    Future.delayed(const Duration(milliseconds: 2000), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _initializeStats();
  }

  @override
  void didUpdateWidget(WorkoutStatsRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.sessions != widget.sessions) _initializeStats();
  }

  void _initializeStats() {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final completedWorkouts = widget.sessions
        .where((x) => x.isCompleted)
        .length;
    final avgDuration = _calculateAvgDuration();

    _stats = [
      StatCardData(
        id: 'total',
        icon: Icons.fitness_center_rounded,
        value: widget.sessions.length.toString(),
        label: s.total_workouts,
        status: s.active,
        color: isDark ? const Color(0xFF66BB6A) : ColorsManager.primaryGreen,
      ),
      StatCardData(
        id: 'duration',
        icon: Icons.timer_outlined,
        value: '$avgDuration${s.minutes_short}',
        label: s.avg_duration,
        status: s.average,
        color: isDark ? const Color(0xFFFFB74D) : ColorsManager.orange,
      ),
      StatCardData(
        id: 'completed',
        icon: Icons.check_circle_rounded,
        value: completedWorkouts.toString(),
        label: s.completed,
        status: s.done,
        color: isDark ? const Color(0xFF42A5F5) : ColorsManager.info,
      ),
    ];

    if (_displayStats.isEmpty) {
      _displayStats = List.from(_stats);
    } else {
      for (var i = 0; i < _displayStats.length; i++) {
        _displayStats[i] = _stats.firstWhere(
          (item) => item.id == _displayStats[i].id,
        );
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int _calculateAvgDuration() {
    final withDuration = widget.sessions.where(
      (s) => s.durationMinutes != null,
    );
    if (withDuration.isEmpty) return 0;
    final total = withDuration
        .map((s) => s.durationMinutes!)
        .fold<int>(0, (prev, curr) => prev + curr);
    return total ~/ withDuration.length;
  }

  @override
  Widget build(BuildContext context) {
    if (_displayStats.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 160.h,
      child: Row(
        children: _displayStats.map((stat) {
          return Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: FramedStatCard(
                key: ValueKey(stat.id),
                icon: stat.icon,
                value: stat.value,
                label: stat.label,
                status: stat.status,
                color: stat.color,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
