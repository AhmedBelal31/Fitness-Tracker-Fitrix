import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../../progress/presentation/cubit/progress_cubit.dart';
import '../../../../progress/presentation/cubit/progress_state.dart';
import '../../../../progress/presentation/widgets/progress_charts/chart_type_switcher.dart';
import '../../../../progress/presentation/widgets/progress_charts/time_period_selector.dart';
import 'exercise_metric_selector.dart';
import 'exercise_progress_chart_view.dart';
import 'exercise_progress_helpers.dart';
import 'exercise_progress_stats_summary.dart';

class ExerciseProgressContent extends StatelessWidget {
  final ExerciseProgressLoaded state;

  const ExerciseProgressContent({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TimePeriodSelector(
            selectedPeriod: state.selectedPeriod,
            onPeriodChanged: (period) =>
                context.read<ProgressCubit>().changeExerciseTimePeriod(period),
          ),
          SizedBox(height: 20.h),
          ExerciseMetricSelector(
            selectedMetric: state.selectedMetric,
            onMetricChanged: (metric) =>
                context.read<ProgressCubit>().changeExerciseMetric(metric),
          ),
          SizedBox(height: 20.h),
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).cardTheme.color,
              borderRadius: BorderRadius.circular(16.r),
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
                      Expanded(
                        child: Text(
                          getExerciseMetricTitle(state.selectedMetric, s),
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: ColorsManager.getPrimaryText(context),
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      ChartTypeSwitcher(
                        selectedType: state.selectedChartType,
                        onTypeChanged: (type) => context
                            .read<ProgressCubit>()
                            .changeExerciseChartType(type),
                      ),
                    ],
                  ),
                ),
                ExerciseProgressChartView(state: state),
                ExerciseProgressStatsSummary(state: state),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
