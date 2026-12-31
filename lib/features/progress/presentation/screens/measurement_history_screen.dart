import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fitrix/core/di/get_it.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../generated/l10n.dart';
import '../cubit/progress_cubit.dart';
import '../cubit/progress_state.dart';
import '../widgets/measurement_history/measurement_chart_card.dart';
import '../widgets/measurement_history/measurement_history_error_view.dart';
import '../widgets/measurement_history/measurement_metric_selector.dart';
import '../widgets/progress_charts/time_period_selector.dart';

class MeasurementHistoryScreen extends StatelessWidget {
  const MeasurementHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di<ProgressCubit>()..loadMeasurementCharts(),
      child: const _MeasurementHistoryView(),
    );
  }
}

class _MeasurementHistoryView extends StatelessWidget {
  const _MeasurementHistoryView();

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          s.measurement_history,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: ColorsManager.getPrimaryText(context),
          ),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        iconTheme: IconThemeData(color: ColorsManager.getPrimaryText(context)),
      ),
      body: BlocBuilder<ProgressCubit, ProgressState>(
        builder: (context, state) {
          if (state is ChartLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: ColorsManager.getPrimaryGreen(context),
              ),
            );
          }
          if (state is ChartError) {
            return MeasurementHistoryErrorView(
              message: state.message,
              onRetry: () =>
                  context.read<ProgressCubit>().loadMeasurementCharts(),
            );
          }
          if (state is ChartLoaded) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TimePeriodSelector(
                    selectedPeriod: state.selectedPeriod,
                    onPeriodChanged: (period) =>
                        context.read<ProgressCubit>().changeTimePeriod(period),
                  ),
                  SizedBox(height: 20.h),
                  MeasurementMetricSelector(
                    selectedMetric: state.selectedMetric,
                    onMetricChanged: (metric) =>
                        context.read<ProgressCubit>().changeMetric(metric),
                  ),
                  SizedBox(height: 20.h),
                  MeasurementChartCard(
                    state: state,
                    onChartTypeChanged: (type) =>
                        context.read<ProgressCubit>().changeChartType(type),
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
