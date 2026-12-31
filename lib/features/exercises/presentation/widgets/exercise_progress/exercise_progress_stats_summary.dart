import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../../progress/presentation/cubit/progress_state.dart';
import 'exercise_progress_helpers.dart';

class ExerciseProgressStatsSummary extends StatelessWidget {
  final ExerciseProgressLoaded state;

  const ExerciseProgressStatsSummary({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final data = getExerciseChartData(state);
    if (data.isEmpty) return const SizedBox.shrink();

    final s = S.of(context);
    final unit = getExerciseMetricUnit(state.selectedMetric);
    final values = data.map((e) => e.value ?? 0).toList();
    final change = values.last - values.first;
    final avg = values.reduce((a, b) => a + b) / values.length;
    final max = values.reduce((a, b) => a > b ? a : b);

    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(
            label: s.change,
            value: '${change >= 0 ? '+' : ''}${change.toStringAsFixed(1)}$unit',
            isPositive: change >= 0,
          ),
          _StatItem(label: s.average, value: '${avg.toStringAsFixed(1)}$unit'),
          _StatItem(label: s.peak, value: '${max.toStringAsFixed(1)}$unit'),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final bool? isPositive;

  const _StatItem({required this.label, required this.value, this.isPositive});

  @override
  Widget build(BuildContext context) {
    final valueColor = isPositive == null
        ? ColorsManager.getPrimaryText(context)
        : (isPositive! ? ColorsManager.success : ColorsManager.error);

    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: ColorsManager.getSecondaryText(context),
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}
