import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../data/models/measurement_chart_models.dart';
import 'bar_chart/bar_chart_empty_state.dart';
import 'bar_chart/bar_chart_helpers.dart';

class ProgressBarChart extends StatelessWidget {
  final List<ChartDataPoint> data;
  final String unit;
  final Color barColor;

  const ProgressBarChart({
    super.key,
    required this.data,
    required this.unit,
    required this.barColor,
  });

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const BarChartEmptyState();

    final leftInterval = barChartLeftInterval(data);
    final secondaryText = ColorsManager.getSecondaryText(context);
    final tooltipBg =
        Theme.of(context).cardTheme.color ??
        ColorsManager.getScaffoldBackground(context);
    final showInterval = barChartBottomTitleInterval(data.length);
    final width = barChartWidth(data.length);

    return Container(
      height: 320.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: barChartMaxY(data),
          minY: barChartMinY(data),
          groupsSpace: 4.w,
          barTouchData: BarTouchData(
            enabled: true,
            touchTooltipData: BarTouchTooltipData(
              getTooltipColor: (_) => tooltipBg,
              tooltipBorderRadius: BorderRadius.circular(8.r),
              tooltipPadding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 8.h,
              ),
              getTooltipItem: (group, _, rod, _) {
                if (group.x < 0 || group.x >= data.length) return null;
                final date = data[group.x].date;
                return BarTooltipItem(
                  '${rod.toY.toStringAsFixed(1)}$unit\n${DateFormat('MMM d, yyyy').format(date)}',
                  TextStyle(
                    fontSize: 12,
                    color: ColorsManager.getPrimaryText(context),
                    fontWeight: FontWeight.w600,
                  ),
                );
              },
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
                reservedSize: 40.h,
                getTitlesWidget: (value, _) {
                  final index = value.toInt();
                  if (index < 0 || index >= data.length) {
                    return const SizedBox.shrink();
                  }
                  if (index % showInterval != 0 && index != data.length - 1) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: EdgeInsets.only(top: 8.h),
                    child: Text(
                      formatBarChartDateLabel(data[index].date, data.length),
                      style: TextStyle(fontSize: 9.sp, color: secondaryText),
                      textAlign: TextAlign.center,
                    ),
                  );
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: leftInterval,
                reservedSize: 50.w,
                getTitlesWidget: (value, _) => Text(
                  '${value.toInt()}$unit',
                  style: TextStyle(fontSize: 10.sp, color: secondaryText),
                ),
              ),
            ),
          ),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: leftInterval,
            getDrawingHorizontalLine: (_) => FlLine(
              color: secondaryText.withValues(alpha: 0.2),
              strokeWidth: 1,
            ),
          ),
          borderData: FlBorderData(show: false),
          barGroups: data.asMap().entries.map((entry) {
            return BarChartGroupData(
              x: entry.key,
              barRods: [
                BarChartRodData(
                  toY: entry.value.value ?? 0,
                  gradient: LinearGradient(
                    colors: [barColor, barColor.withValues(alpha: 0.7)],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                  width: width,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(4.r),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
