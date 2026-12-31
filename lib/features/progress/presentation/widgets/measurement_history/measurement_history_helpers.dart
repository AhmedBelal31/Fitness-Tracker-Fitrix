import 'package:flutter/material.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/measurement_chart_models.dart';
import '../../../data/models/progress_models.dart';
import '../../cubit/progress_state.dart';

List<ChartDataPoint> getMeasurementChartData(ChartLoaded state) {
  switch (state.selectedMetric) {
    case MeasurementCardType.weight:
      return state.charts.weightChart;
    case MeasurementCardType.bodyFat:
      return state.charts.bodyFatChart;
    case MeasurementCardType.muscleMass:
      return state.charts.muscleMassChart;
  }
}

String getMeasurementUnit(MeasurementCardType type) {
  switch (type) {
    case MeasurementCardType.weight:
    case MeasurementCardType.muscleMass:
      return 'kg';
    case MeasurementCardType.bodyFat:
      return '%';
  }
}

Color getMeasurementColor(MeasurementCardType type) {
  switch (type) {
    case MeasurementCardType.weight:
      return ColorsManager.primaryGreen;
    case MeasurementCardType.bodyFat:
      return ColorsManager.info;
    case MeasurementCardType.muscleMass:
      return ColorsManager.warning;
  }
}

String getMeasurementTitle(MeasurementCardType type, S s) {
  switch (type) {
    case MeasurementCardType.weight:
      return s.weight_progress;
    case MeasurementCardType.bodyFat:
      return s.body_fat_progress;
    case MeasurementCardType.muscleMass:
      return s.muscle_mass_progress;
  }
}
