import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/features/progress/data/models/measurement_chart_models.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

double lineChartBottomInterval(int length) {
  if (length <= 7) return 1;
  if (length <= 30) return 5;
  if (length <= 90) return 15;
  return 30;
}

LineChartBarData buildProgressLineBarData({
  required List<ChartDataPoint> data,
  required Color lineColor,
  required bool isDark,
}) {
  return LineChartBarData(
    spots: data
        .asMap()
        .entries
        .map((e) => FlSpot(e.key.toDouble(), e.value.value ?? 0))
        .toList(),
    isCurved: true,
    gradient: LinearGradient(
      colors: [lineColor, lineColor.withValues(alpha: 0.7)],
    ),
    barWidth: 3,
    isStrokeCapRound: true,
    dotData: FlDotData(
      show: true,
      getDotPainter: (_, _, _, _) => FlDotCirclePainter(
        radius: 4,
        color: isDark ? ColorsManager.darkScaffold : Colors.white,
        strokeWidth: 2,
        strokeColor: lineColor,
      ),
    ),
    belowBarData: BarAreaData(
      show: true,
      gradient: LinearGradient(
        colors: [
          lineColor.withValues(alpha: 0.3),
          lineColor.withValues(alpha: 0.0),
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
    ),
  );
}
