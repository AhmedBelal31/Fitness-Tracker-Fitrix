import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../cubit/progress_state.dart';
import 'measurement_history_helpers.dart';

class MeasurementStatsSummary extends StatelessWidget {
  final ChartLoaded state;

  const MeasurementStatsSummary({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final data = getMeasurementChartData(state);
    if (data.isEmpty) return const SizedBox.shrink();

    final s = S.of(context);
    final unit = getMeasurementUnit(state.selectedMetric);
    final values = data.map((e) => e.value ?? 0).toList();
    final change = values.last - values.first;
    final avg = values.reduce((a, b) => a + b) / values.length;
    final max = values.reduce((a, b) => a > b ? a : b);
    final min = values.reduce((a, b) => a < b ? a : b);

    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: _StatItem(
              label: s.change,
              value: '${change.toStringAsFixed(1)}$unit',
              isPositive: change >= 0,
            ),
          ),
          Expanded(
            child: _StatItem(
              label: s.average,
              value: '${avg.toStringAsFixed(1)}$unit',
            ),
          ),
          Expanded(
            child: _StatItem(
              label: s.max_value,
              value: '${max.toStringAsFixed(1)}$unit',
            ),
          ),
          Expanded(
            child: _StatItem(
              label: s.min_value,
              value: '${min.toStringAsFixed(1)}$unit',
            ),
          ),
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
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: ColorsManager.getSecondaryText(context),
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: valueColor,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
