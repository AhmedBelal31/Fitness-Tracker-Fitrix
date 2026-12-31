import 'package:fitrix/features/progress/data/models/measurement_chart_models.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

int barChartBottomTitleInterval(int length) {
  if (length <= 7) return 1;
  if (length <= 14) return 2;
  if (length <= 30) return 5;
  if (length <= 60) return 10;
  if (length <= 90) return 15;
  return 30;
}

double barChartWidth(int length) {
  if (length <= 7) return 16.w;
  if (length <= 14) return 12.w;
  if (length <= 30) return 8.w;
  if (length <= 60) return 6.w;
  return 4.w;
}

double barChartMinY(List<ChartDataPoint> data) {
  if (data.isEmpty) return 0;
  final min = data.map((e) => e.value ?? 0).reduce((a, b) => a < b ? a : b);
  return (min - 10).clamp(0, double.infinity);
}

double barChartMaxY(List<ChartDataPoint> data) {
  if (data.isEmpty) return 100;
  final max = data.map((e) => e.value ?? 0).reduce((a, b) => a > b ? a : b);
  return max + 10;
}

double barChartLeftInterval(List<ChartDataPoint> data) {
  final range = barChartMaxY(data) - barChartMinY(data);
  if (range <= 50) return 10;
  if (range <= 100) return 20;
  if (range <= 200) return 40;
  return 50;
}

String formatBarChartDateLabel(DateTime date, int totalPoints) {
  if (totalPoints <= 7) return DateFormat('EEE').format(date);
  if (totalPoints <= 30) return DateFormat('d').format(date);
  if (totalPoints <= 90) return DateFormat('MMM d').format(date);
  return DateFormat('MMM').format(date);
}
