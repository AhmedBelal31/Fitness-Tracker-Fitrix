import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../../progress/data/models/measurement_chart_models.dart';
import '../../../../progress/presentation/cubit/progress_state.dart';
import '../../../../progress/presentation/widgets/progress_charts/progress_area_chart.dart';
import '../../../../progress/presentation/widgets/progress_charts/progress_bar_chart.dart';
import '../../../../progress/presentation/widgets/progress_charts/progress_line_chart.dart';
import 'exercise_progress_helpers.dart';

class ExerciseProgressChartView extends StatelessWidget {
  final ExerciseProgressLoaded state;

  const ExerciseProgressChartView({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final data = getExerciseChartData(state);
    final unit = getExerciseMetricUnit(state.selectedMetric);
    final color = getExerciseMetricColor(state.selectedMetric);

    if (data.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(40.w),
        child: Column(
          children: [
            Icon(
              Icons.insert_chart_outlined,
              size: 64.sp,
              color: ColorsManager.getSecondaryText(context),
            ),
            SizedBox(height: 16.h),
            Text(
              S.of(context).no_data_available,
              style: TextStyle(
                fontSize: 14,
                color: ColorsManager.getSecondaryText(context),
              ),
            ),
          ],
        ),
      );
    }

    switch (state.selectedChartType) {
      case ChartType.line:
        return ProgressLineChart(
          key: ValueKey(
            'exercise_line_${state.selectedMetric}_${state.selectedPeriod}',
          ),
          data: data,
          unit: unit,
          lineColor: color,
        );
      case ChartType.bar:
        return ProgressBarChart(
          key: ValueKey(
            'exercise_bar_${state.selectedMetric}_${state.selectedPeriod}',
          ),
          data: data,
          unit: unit,
          barColor: color,
        );
      case ChartType.area:
        return ProgressAreaChart(
          key: ValueKey(
            'exercise_area_${state.selectedMetric}_${state.selectedPeriod}',
          ),
          data: data,
          unit: unit,
          areaColor: color,
        );
    }
  }
}
