import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../data/models/measurement_chart_models.dart';
import 'bar_chart/bar_chart_helpers.dart';
import 'line_chart/line_chart_empty_state.dart';
import 'line_chart/line_chart_helpers.dart';

class ProgressLineChart extends StatelessWidget {
  final List<ChartDataPoint> data;
  final String unit;
  final Color lineColor;

  const ProgressLineChart({
    super.key,
    required this.data,
    required this.unit,
    required this.lineColor,
  });

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const LineChartEmptyState();

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondaryText = ColorsManager.getSecondaryText(context);
    final tooltipBg =
        Theme.of(context).cardTheme.color ??
        ColorsManager.getScaffoldBackground(context);

    return Container(
      height: 320.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 1,
            getDrawingHorizontalLine: (_) => FlLine(
              color: secondaryText.withValues(alpha: 0.2),
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            show: true,
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 32.h,
                interval: lineChartBottomInterval(data.length),
                getTitlesWidget: (value, _) {
                  final index = value.toInt();
                  if (index < 0 || index >= data.length) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: EdgeInsets.only(top: 8.h),
                    child: Text(
                      DateFormat('MMM d').format(data[index].date),
                      style: TextStyle(fontSize: 9.sp, color: secondaryText),
                    ),
                  );
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 45.w,
                getTitlesWidget: (value, _) => Text(
                  '${value.toInt()}$unit',
                  style: TextStyle(fontSize: 10.sp, color: secondaryText),
                ),
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: (data.length - 1).toDouble(),
          minY: barChartMinY(data),
          maxY: barChartMaxY(data),
          lineBarsData: [
            buildProgressLineBarData(
              data: data,
              lineColor: lineColor,
              isDark: isDark,
            ),
          ],
          lineTouchData: LineTouchData(
            enabled: true,
            touchTooltipData: LineTouchTooltipData(
              getTooltipColor: (_) => tooltipBg,
              tooltipBorderRadius: BorderRadius.circular(8.r),
              tooltipPadding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 8.h,
              ),
              getTooltipItems: (touchedSpots) => touchedSpots.map((spot) {
                final index = spot.x.toInt();
                if (index < 0 || index >= data.length) return null;
                final date = data[index].date;
                return LineTooltipItem(
                  '${spot.y.toStringAsFixed(1)}$unit\n${DateFormat('MMM d').format(date)}',
                  TextStyle(
                    fontSize: 12,
                    color: ColorsManager.getPrimaryText(context),
                    fontWeight: FontWeight.w600,
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
