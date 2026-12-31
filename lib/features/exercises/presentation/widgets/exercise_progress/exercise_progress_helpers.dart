import 'package:flutter/material.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../../progress/data/models/measurement_chart_models.dart';
import '../../../../progress/presentation/cubit/progress_state.dart';

List<ChartDataPoint> getExerciseChartData(ExerciseProgressLoaded state) {
  switch (state.selectedMetric) {
    case ExerciseMetricType.weight:
      return state.charts.weightProgression;
    case ExerciseMetricType.volume:
      return state.charts.volumeProgression;
    case ExerciseMetricType.reps:
      return state.charts.repsProgression;
  }
}

String getExerciseMetricUnit(ExerciseMetricType type) {
  switch (type) {
    case ExerciseMetricType.weight:
      return 'kg';
    case ExerciseMetricType.volume:
    case ExerciseMetricType.reps:
      return '';
  }
}

Color getExerciseMetricColor(ExerciseMetricType type) {
  switch (type) {
    case ExerciseMetricType.weight:
      return ColorsManager.primaryGreen;
    case ExerciseMetricType.volume:
      return ColorsManager.info;
    case ExerciseMetricType.reps:
      return ColorsManager.warning;
  }
}

String getExerciseMetricTitle(ExerciseMetricType type, S s) {
  switch (type) {
    case ExerciseMetricType.weight:
      return s.weight_progress;
    case ExerciseMetricType.volume:
      return s.volume_progress;
    case ExerciseMetricType.reps:
      return s.reps_progress;
  }
}
