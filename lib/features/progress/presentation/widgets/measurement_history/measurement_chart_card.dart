import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/measurement_chart_models.dart';
import '../../cubit/progress_state.dart';
import '../progress_charts/chart_type_switcher.dart';
import '../progress_charts/progress_area_chart.dart';
import '../progress_charts/progress_bar_chart.dart';
import '../progress_charts/progress_line_chart.dart';
import 'measurement_history_helpers.dart';
import 'measurement_stats_summary.dart';

class MeasurementChartCard extends StatelessWidget {
  final ChartLoaded state;
  final ValueChanged<ChartType> onChartTypeChanged;

  const MeasurementChartCard({
    super.key,
    required this.state,
    required this.onChartTypeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dividerColor = isDark
        ? ColorsManager.darkBorder
        : ColorsManager.lightBorder;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isDark
              ? ColorsManager.darkBorder.withValues(alpha: 0.5)
              : Colors.transparent,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    getMeasurementTitle(state.selectedMetric, s),
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: ColorsManager.getPrimaryText(context),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: 12.w),
                ChartTypeSwitcher(
                  selectedType: state.selectedChartType,
                  onTypeChanged: onChartTypeChanged,
                ),
              ],
            ),
          ),
          Container(
            height: 1,
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            color: dividerColor,
          ),
          _SelectedMeasurementChart(state: state),
          Container(
            height: 1,
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            color: dividerColor,
          ),
          MeasurementStatsSummary(state: state),
        ],
      ),
    );
  }
}

class _SelectedMeasurementChart extends StatelessWidget {
  final ChartLoaded state;

  const _SelectedMeasurementChart({required this.state});

  @override
  Widget build(BuildContext context) {
    final data = getMeasurementChartData(state);
    final unit = getMeasurementUnit(state.selectedMetric);
    final color = getMeasurementColor(state.selectedMetric);

    return switch (state.selectedChartType) {
      ChartType.line => ProgressLineChart(
        key: ValueKey('line_${state.selectedMetric}'),
        data: data,
        unit: unit,
        lineColor: color,
      ),
      ChartType.bar => ProgressBarChart(
        key: ValueKey('bar_${state.selectedMetric}'),
        data: data,
        unit: unit,
        barColor: color,
      ),
      ChartType.area => ProgressAreaChart(
        key: ValueKey('area_${state.selectedMetric}'),
        data: data,
        unit: unit,
        areaColor: color,
      ),
    };
  }
}
