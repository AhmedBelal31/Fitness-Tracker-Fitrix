import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/statistics_model.dart';
import 'statistics/animated_stat_card.dart';
import 'statistics/personal_bests_card.dart';
import 'statistics/statistics_loading_row.dart';

class StatisticsCards extends StatefulWidget {
  final StatisticsResponse? statistics;
  final S s;

  const StatisticsCards({super.key, required this.statistics, required this.s});

  @override
  State<StatisticsCards> createState() => _StatisticsCardsState();
}

class _StatisticsCardsState extends State<StatisticsCards>
    with TickerProviderStateMixin {
  late final List<AnimationController> _controllers;
  late final List<Animation<double>> _scaleAnimations;
  late final List<Animation<double>> _fadeAnimations;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      4,
      (_) => AnimationController(
        duration: const Duration(milliseconds: 800),
        vsync: this,
      ),
    );
    _scaleAnimations = _controllers
        .map(
          (c) => Tween<double>(
            begin: 0.8,
            end: 1.0,
          ).animate(CurvedAnimation(parent: c, curve: Curves.easeOutBack)),
        )
        .toList();
    _fadeAnimations = _controllers
        .map((c) => Tween<double>(begin: 0.0, end: 1.0).animate(c))
        .toList();

    for (var i = 0; i < _controllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 100), () {
        if (mounted) _controllers[i].forward();
      });
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stats = widget.statistics;
    if (stats == null) return const StatisticsLoadingRow();

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: AnimatedStatCard(
                icon: Icons.fitness_center,
                value: stats.workoutsCount.toString(),
                label: widget.s.workouts,
                color: ColorsManager.primaryGreen,
                controller: _controllers[0],
                scaleAnimation: _scaleAnimations[0],
                fadeAnimation: _fadeAnimations[0],
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: AnimatedStatCard(
                icon: Icons.emoji_events,
                value: stats.recordsCount.toString(),
                label: widget.s.records,
                color: ColorsManager.warning,
                controller: _controllers[1],
                scaleAnimation: _scaleAnimations[1],
                fadeAnimation: _fadeAnimations[1],
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Row(
          children: [
            Expanded(
              child: AnimatedStatCard(
                icon: Icons.timer_outlined,
                value:
                    '${stats.averageWorkoutDuration.toStringAsFixed(0)}${widget.s.minutes_short}',
                label: widget.s.avg_duration,
                color: ColorsManager.info,
                controller: _controllers[2],
                scaleAnimation: _scaleAnimations[2],
                fadeAnimation: _fadeAnimations[2],
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: AnimatedStatCard(
                icon: Icons.trending_up,
                value: stats.averageWorkoutsPerWeek.toStringAsFixed(1),
                label: widget.s.per_week,
                color: ColorsManager.success,
                controller: _controllers[3],
                scaleAnimation: _scaleAnimations[3],
                fadeAnimation: _fadeAnimations[3],
              ),
            ),
          ],
        ),
        if (stats.personalBestWeight > 0) ...[
          SizedBox(height: 16.h),
          PersonalBestsCard(stats: stats, s: widget.s),
        ],
      ],
    );
  }
}
